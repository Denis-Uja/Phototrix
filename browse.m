function varargout = browse(varargin)

global image;
global editImage;
global actions;
global actionsIndex;
global brightness;
global brightnessIndex;
global contrast;
global contrastIndex;
global resolution;
global resolutionIndex;
global rotation;
global rotationIndex;
global resize;
global resizeIndex;
global flippedH;
global flippedV;
global isCropped;
global croppedImage;

global colorType;
global imageTransformsIndex;
global imageTransforms;

global mappedImage;
global isMapped;


gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @browse_OpeningFcn, ...
                   'gui_OutputFcn',  @browse_OutputFcn, ...
                   'gui_LayoutFcn',  [] , ...
                   'gui_Callback',   []);
if nargin && ischar(varargin{1})
    gui_State.gui_Callback = str2func(varargin{1});
end

if nargout
    [varargout{1:nargout}] = gui_mainfcn(gui_State, varargin{:});
else
    gui_mainfcn(gui_State, varargin{:});
end

function browse_OpeningFcn(hObject, eventdata, handles, varargin)

handles.output = hObject;
guidata(hObject, handles);



function varargout = browse_OutputFcn(hObject, eventdata, handles) 
varargout{1} = handles.output;


function pushbutton_Callback(hObject, eventdata, handles)

global image ;
global editImage;
global actionsIndex;
global brightness;
global brightnessIndex;
global contrast;
global contrastIndex;
global resolutionIndex;
global resolution;
global rotation;
global rotationIndex;
global resize;
global resizeIndex;
global flippedH;
global flippedV;
global isCropped;
global croppedImage;
global colorType;
global indexedY;
global indexedMap;
global imageTransformsIndex;

global mappedImage;
global isMapped;


global height ;
global width;
global whIndex;


global originalHeight ;
global originalWidth;

[filename filepath]=uigetfile({'*.jpg';'*.png';'*.bmp'; '*.tif'},'File Selector');
raw = strcat(filepath,filename);
info = imfinfo(raw);
image = imread(raw);
originalWidth = info.Height;
originalHeight = info.Width;
width(1) = originalHeight;
height(1) = originalWidth;
whIndex = 1;
editImage = image;
actionsIndex = 0;
brightness(1) = 0;
brightnessIndex = 1;
contrast(1) = 0;
contrastIndex = 1;
resolution(1) = 100;
resolutionIndex = 1;
rotationIndex = 1;
rotation(rotationIndex) = 0;
resize(1) = 100;
resizeIndex = 1;
flippedH = 0;
flippedV = 0;
isCropped = 0;
croppedImage = image;
colorType = info(1).ColorType;
mappedImage = image;
isMapped = 0;

imageTransformsIndex = 0;

isIndexed = strcmp(colorType, 'indexed');
if isIndexed == 1
    [indexedY, indexedMap] = imread(raw);
end

set(handles.text14, 'string', colorType);
axes(handles.axes1);
imshow(image);
axes(handles.axes4);
imshow(image);
set(handles.edit1,'string',filepath);
set(handles.edit2,'string',filename);

set(handles.edit16,'string',width);
set(handles.edit15,'string',height);

isGrayscale = strcmp(colorType, 'grayscale');
isTruecolor = strcmp(colorType, 'truecolor');
isIndexed = strcmp(colorType, 'indexed');
if isGrayscale == 1
    set(handles.radiobutton1, 'Enable', 'off');
    set(handles.radiobutton2, 'Enable', 'off');
    set(handles.radiobutton3, 'Enable', 'off');
    set(handles.radiobutton5, 'Enable', 'off');
    
    set(handles.radiobutton4, 'Enable', 'on');
    set(handles.radiobutton6, 'Enable', 'on');
    set(handles.radiobutton6, 'Value', 1.0);
    
elseif isTruecolor == 1
    set(handles.radiobutton1, 'Enable', 'off');
    set(handles.radiobutton4, 'Enable', 'off');
    set(handles.radiobutton6, 'Enable', 'off');
    set(handles.radiobutton5, 'Enable', 'off');
    
    set(handles.radiobutton2, 'Enable', 'on');
    set(handles.radiobutton3, 'Enable', 'on');
    set(handles.radiobutton3, 'Value', 1.0);
elseif isIndexed == 1
    set(handles.radiobutton4, 'Enable', 'off');
    set(handles.radiobutton2, 'Enable', 'off');
    set(handles.radiobutton3, 'Enable', 'off');
    set(handles.radiobutton6, 'Enable', 'off');
    
    set(handles.radiobutton1, 'Enable', 'on');
    set(handles.radiobutton5, 'Enable', 'on');
    set(handles.radiobutton5, 'Value', 1.0);
end
x = strcmp(colorType, 'grayscale');
if x ~= 1
    set(handles.popupmenu2, 'Enable', 'off');
    set(handles.pushbutton29, 'Enable', 'off');
end
x = strcmp(colorType, 'truecolor');
if x ~= 1    
    set(handles.checkbox7, 'Enable', 'off');
    set(handles.checkbox6, 'Enable', 'off');
    set(handles.checkbox7, 'Value', 0);
    set(handles.checkbox6, 'Value', 0);
end


function edit1_Callback(hObject, eventdata, handles)

function edit1_CreateFcn(hObject, eventdata, handles)

if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit2_Callback(hObject, eventdata, handles)

function edit2_CreateFcn(hObject, eventdata, handles)

if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit3_Callback(hObject, eventdata, handles)



function edit3_CreateFcn(hObject, eventdata, handles)

if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit4_Callback(hObject, eventdata, handles)


function edit4_CreateFcn(hObject, eventdata, handles)


if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function pushbutton9_Callback(hObject, eventdata, handles)

function slider1_CreateFcn(hObject, eventdata, handles)

if isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor',[.9 .9 .9]);
end



function edit5_Callback(hObject, eventdata, handles)

function edit5_CreateFcn(hObject, eventdata, handles)

if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


function slider2_CreateFcn(hObject, eventdata, handles)

if isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor',[.9 .9 .9]);
end


function checkbox2_Callback(hObject, eventdata, handles)

global flippedH;

if flippedH == 0
    flippedH = 1;
else
    flippedH = 0;
end

myReshape(handles);


function pushbutton6_Callback(hObject, eventdata, handles)

[filename, pathname] = uiputfile('*.m',...
                       'Pick a MATLAB program file');
if isequal(filename,0) || isequal(pathname,0)
   
else
        F = getframe(handles.axes4);
        finalimage = frame2im(F);
        outfile = fullfile(pathname,filename);
        imwrite(finalimage, outfile);
end


function pushbutton13_Callback(hObject, eventdata, handles)

global isCropped;
global image;
global croppedImage;
isCropped = 1;
axes(handles.axes1);
croppedImage = imcrop(image);
myReshape(handles);

function slider3_Callback(hObject, eventdata, handles)

function slider3_CreateFcn(hObject, eventdata, handles)

if isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor',[.9 .9 .9]);
end


function checkbox3_Callback(hObject, eventdata, handles)

global flippedV;

if flippedV == 0
    flippedV = 1;
else
    flippedV = 0;
end

myReshape(handles);


function popupmenu2_Callback(hObject, eventdata, handles)

global isMapped;

isMapped = 1;

myReshape(handles);



function popupmenu2_CreateFcn(hObject, eventdata, handles)

if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


function slider8_Callback(hObject, eventdata, handles)

function slider8_CreateFcn(hObject, eventdata, handles)

if isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor',[.9 .9 .9]);
end


function slider9_Callback(hObject, eventdata, handles)

function slider9_CreateFcn(hObject, eventdata, handles)

if isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor',[.9 .9 .9]);
end


function slider10_Callback(hObject, eventdata, handles)

global actions;
global actionsIndex;
global resolution;
global resolutionIndex;

percentage = get(handles.slider10,'Value'); 
resolutionIndex = resolutionIndex + 1;
resolution(resolutionIndex) = percentage;
actionsIndex = actionsIndex + 1;
actions(actionsIndex) = 3;

myReshape(handles);

function slider10_CreateFcn(hObject, eventdata, handles)

if isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor',[.9 .9 .9]);
end


function pushbutton15_Callback(hObject, eventdata, handles)

global actions;
global actionsIndex;
global brightness;
global brightnessIndex;
global contrast;
global contrastIndex;
global resolutionIndex;
global resolution;
global rotation;
global rotationIndex;
global resize;
global resizeIndex;
global whIndex;
global width;
global height;
global colorType;
global imageTransformsIndex;

if actionsIndex > 0
    action = actions(actionsIndex);
    actionsIndex = actionsIndex - 1;
    switch action
        case 1 %brightness
            brightnessIndex = brightnessIndex - 1;
            set(handles.edit9, 'Value', brightness(brightnessIndex));
            set(handles.edit9, 'string', brightness(brightnessIndex));
        case 2 %contrast
            contrastIndex = contrastIndex - 1;
            set(handles.edit10, 'Value', contrast(contrastIndex));
            set(handles.edit10, 'string', contrast(contrastIndex));
        case 3 %resolution
            resolutionIndex = resolutionIndex - 1;
            set(handles.edit11, 'Value', resolution(resolutionIndex));
            set(handles.edit11, 'string', resolution(resolutionIndex));
        case 4 %rotation
            rotationIndex = rotationIndex - 1;
            set(handles.edit12, 'Value', rotation(rotationIndex));
            set(handles.edit12, 'string', rotation(rotationIndex));
        case 5 %resize
            resizeIndex = resizeIndex - 1;
            set(handles.edit14, 'Value', resize(resizeIndex));
            set(handles.edit14, 'string', resize(resizeIndex));
        case 6 %ind2gray
            imageTransformsIndex = imageTransformsIndex - 1;
            colorType = 'indexed';
        case 7 %gray2ind
            imageTransformsIndex = imageTransformsIndex - 1;
            colorType = 'grayscale';
        case 8 %rgb2gray
            imageTransformsIndex = imageTransformsIndex - 1;
            colorType = 'truecolor';
        case 9 %gray2rgb
            imageTransformsIndex = imageTransformsIndex - 1;
            colorType = 'grayscale';
        case 10 %rgb2ind
            imageTransformsIndex = imageTransformsIndex - 1;
            colorType = 'truecolor';
        case 11 %ind2rgb
            imageTransformsIndex = imageTransformsIndex - 1;
            colorType = 'indexed';
        case 12
            whIndex = whIndex - 1;
            set(handles.edit16, 'string', width(whIndex));
            set(handles.edit15, 'string', height(whIndex));
    end
        
    myReshape(handles);
end

function pushbutton16_Callback(hObject, eventdata, handles)
    
global actions;
global actionsIndex;
global brightness;
global brightnessIndex;
global contrast;
global contrastIndex;
global resolutionIndex;
global resolution;
global rotation;
global rotationIndex;
global resize;
global resizeIndex;
global width;
global height;
global whIndex;
global colorType;
global imageTransformsIndex;

if actionsIndex < size(actions, 2)
    actionsIndex = actionsIndex + 1;
    action = actions(actionsIndex);
 
    switch action
        case 1 %brightness
            brightnessIndex = brightnessIndex + 1;
            set(handles.edit9, 'Value', brightness(brightnessIndex));
            set(handles.edit9, 'string', brightness(brightnessIndex));
        case 2 %contrast
            contrastIndex = contrastIndex + 1;
            set(handles.edit10, 'Value', contrast(contrastIndex));
            set(handles.edit10, 'string', contrast(contrastIndex));
        case 3 %resolution
            resolutionIndex = resolutionIndex + 1;
            set(handles.edit11, 'Value', resolution(resolutionIndex));
            set(handles.edit11, 'string', resolution(resolutionIndex));
        case 4 %rotation
            rotationIndex = rotationIndex + 1;
            set(handles.edit12, 'Value', rotation(rotationIndex));
            set(handles.edit12, 'string', rotation(rotationIndex));
        case 5 %resize
            resizeIndex = resizeIndex + 1;
            set(handles.edit14, 'Value', resize(resizeIndex));
            set(handles.edit14, 'string', resize(resizeIndex));
        case 6 %ind2gray
            imageTransformsIndex = imageTransformsIndex + 1;
            colorType = 'indexed';
        case 7 %gray2ind
            imageTransformsIndex = imageTransformsIndex + 1;
            colorType = 'grayscale';
        case 8 %rgb2gray
            imageTransformsIndex = imageTransformsIndex + 1;
            colorType = 'truecolor';
        case 9 %gray2rgb
            imageTransformsIndex = imageTransformsIndex + 1;
            colorType = 'grayscale';
        case 10 %rgb2ind
            imageTransformsIndex = imageTransformsIndex + 1;
            colorType = 'truecolor';
        case 11 %ind2rgb
            imageTransformsIndex = imageTransformsIndex + 1;
            colorType = 'indexed';
        case 12
            whIndex = whIndex + 1;
            set(handles.edit16, 'string', width(whIndex));
            set(handles.edit15, 'string', height(whIndex));
            
    end
        
    myReshape(handles);
end

function edit8_Callback(hObject, eventdata, handles)

function edit8_CreateFcn(hObject, eventdata, handles)



if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


function pushbutton17_Callback(hObject, eventdata, handles)

global actionsIndex;
global actions;
global brightness;
global brightnessIndex;

k =get(handles.edit9,'Value');
if k < 6
    k = (k + 1);
    set(handles.edit9,'Value',k);
    set(handles.edit9,'string',k);
    brightnessIndex = brightnessIndex + 1;
    brightness(brightnessIndex) = k;
    actionsIndex = actionsIndex + 1;
    actions(actionsIndex) = 1;
    myReshape(handles);
end

function pushbutton18_Callback(hObject, eventdata, handles)

global actions;
global actionsIndex;
global brightness;
global brightnessIndex;

k =get(handles.edit9,'Value');
if k > -6
    k = (k - 1);
    set(handles.edit9,'Value',k);
    set(handles.edit9,'string',k);
    brightnessIndex = brightnessIndex + 1;
    brightness(brightnessIndex) = k;
    actionsIndex = actionsIndex + 1;
    actions(actionsIndex) = 1;
    myReshape(handles);
end


function edit9_Callback(hObject, eventdata, handles)

function edit9_CreateFcn(hObject, eventdata, handles)

if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


function pushbutton19_Callback(hObject, eventdata, handles)

global actions;
global actionsIndex;
global contrast;
global contrastIndex;

k = get(handles.edit10,'Value');
if k < 10
    k = (k + 1);
    set(handles.edit10,'Value',k);
    set(handles.edit10,'string',k);
    contrastIndex = contrastIndex + 1;
    contrast(contrastIndex) = k;
    actionsIndex = actionsIndex + 1;
    actions(actionsIndex) = 2;
    myReshape(handles);
end

function pushbutton20_Callback(hObject, eventdata, handles)

global actions;
global actionsIndex;
global contrast;
global contrastIndex;

k =get(handles.edit10,'Value');
if k > -10
    k = (k - 1);
    set(handles.edit10,'Value',k);
    set(handles.edit10,'string',k);
    contrastIndex = contrastIndex + 1;
    contrast(contrastIndex) = k;
    actionsIndex = actionsIndex + 1;
    actions(actionsIndex) = 2;
    myReshape(handles);
end



function edit10_Callback(hObject, eventdata, handles)

function edit10_CreateFcn(hObject, eventdata, handles)

if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


function pushbutton21_Callback(hObject, eventdata, handles)

global actions;
global actionsIndex;
global resolution;
global resolutionIndex;

percentage = get(handles.edit11,'Value');
percentage = percentage+10;
if percentage <= 100
    set(handles.edit11,'Value', percentage);
    set(handles.edit11,'string', percentage);
    resolutionIndex = resolutionIndex + 1;
    resolution(resolutionIndex) = percentage;
    actionsIndex = actionsIndex + 1;
    actions(actionsIndex) = 3;
    myReshape(handles);
end

function pushbutton22_Callback(hObject, eventdata, handles)

global actions;
global actionsIndex;
global resolution;
global resolutionIndex;

percentage = get(handles.edit11,'Value');
percentage = percentage - 10;
if percentage >= 0
    set(handles.edit11,'Value', percentage);
    set(handles.edit11,'string', percentage);
    resolutionIndex = resolutionIndex + 1;
    resolution(resolutionIndex) = percentage;
    actionsIndex = actionsIndex + 1;
    actions(actionsIndex) = 3;
    myReshape(handles);
end

function edit11_Callback(hObject, eventdata, handles)

function edit11_CreateFcn(hObject, eventdata, handles)

if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


function pushbutton23_Callback(hObject, eventdata, handles)

global actions;
global actionsIndex;
global rotation;
global rotationIndex;

angle = get(handles.edit12,'Value');
angle = angle + 5;
if angle <= 360
    rotationIndex = rotationIndex + 1;
    rotation(rotationIndex) = angle;
    actionsIndex = actionsIndex + 1;
    actions(actionsIndex) = 4;
    set(handles.edit12,'string',angle);
    set(handles.edit12,'Value',angle);
    myReshape(handles);
end

function pushbutton24_Callback(hObject, eventdata, handles)

global actions;
global actionsIndex;
global rotation;
global rotationIndex;

angle = get(handles.edit12,'Value');
angle = angle - 5;
if angle >= 0
    rotationIndex = rotationIndex + 1;
    rotation(rotationIndex) = angle;
    actionsIndex = actionsIndex + 1;
    actions(actionsIndex) = 4;
    set(handles.edit12,'string',angle);
    set(handles.edit12,'Value',angle);
    myReshape(handles);
end

function edit12_Callback(hObject, eventdata, handles)

function edit12_CreateFcn(hObject, eventdata, handles)

if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


function pushbutton25_Callback(hObject, eventdata, handles)

global actions;
global actionsIndex;
global resize;
global resizeIndex;

percentage = get(handles.edit14,'Value');  
percentage = percentage + 10;
if percentage <= 100
    resizeIndex = resizeIndex + 1;
    resize(resizeIndex) = percentage;
    actionsIndex = actionsIndex + 1;
    actions(actionsIndex) = 5;
    set(handles.edit14,'string',percentage);
    set(handles.edit14,'Value',percentage);    
    myReshape(handles);
end

function pushbutton26_Callback(hObject, eventdata, handles)

global actions;
global actionsIndex;
global resize;
global resizeIndex;

percentage = get(handles.edit14,'Value');  
percentage = percentage - 10;
if percentage >= 0
    resizeIndex = resizeIndex + 1;
    resize(resizeIndex) = percentage;
    actionsIndex = actionsIndex + 1;
    actions(actionsIndex) = 5;
    set(handles.edit14,'string',percentage);
    set(handles.edit14,'Value',percentage);    
    myReshape(handles);
end


function edit14_Callback(hObject, eventdata, handles)

function edit14_CreateFcn(hObject, eventdata, handles)

if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


function pushbutton27_Callback(hObject, eventdata, handles)

global isCropped;
isCropped = 0;
myReshape(handles);


function popupmenu3_Callback(hObject, eventdata, handles)


global isind2gray;
global isgray2ind;
global isrgb2gray;
global isgray2rgb;
global isind2rgb;
global isrgb2ind;
global actions;
global actionsIndex;

contents = cellstr(get(hObject,'String'));
content = contents{get(hObject,'Value')};
switch content
    case 'ind2gray'
        isind2gray = 1;
        actionsIndex = actionsIndex + 1;
        actions(actionsIndex) = 6;
    case 'gray2ind'
        isgray2ind = 1;
        actionsIndex = actionsIndex + 1;
        actions(actionsIndex) = 7;
    case 'rgb2gray'
        isrgb2gray = 1;
        actionsIndex = actionsIndex + 1;
        actions(actionsIndex) = 8;
    case 'gray2rgb'
        isgray2rgb = 1;
        actionsIndex = actionsIndex + 1;
        actions(actionsIndex) = 9;
    case 'rgb2ind'
        isrgb2ind = 1;
        actionsIndex = actionsIndex + 1;
        actions(actionsIndex) = 10;
    case 'ind2rgb'
        isind2rgb = 1;
        actionsIndex = actionsIndex + 1;
        actions(actionsIndex) = 11;
end

myReshape(handles);


function popupmenu3_CreateFcn(hObject, eventdata, handles)

if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


function radiobutton1_Callback(hObject, eventdata, handles)

function radiobutton2_Callback(hObject, eventdata, handles)

function radiobutton3_Callback(hObject, eventdata, handles)

function radiobutton4_Callback(hObject, eventdata, handles)

function radiobutton5_Callback(hObject, eventdata, handles)

function radiobutton6_Callback(hObject, eventdata, handles)

function pushbutton28_Callback(hObject, eventdata, handles)

global imageTransformsIndex;
global imageTransforms;
global actions;
global actionsIndex;

u = get(get(handles.uipanel8,'SelectedObject'), 'string');
switch u
    case 'ind2gray'
        imageTransformsIndex = imageTransformsIndex + 1;
        imageTransforms(imageTransformsIndex) = 6;
        actionsIndex = actionsIndex + 1;
        actions(actionsIndex) = 6;
    case 'gray2ind'
        imageTransformsIndex = imageTransformsIndex + 1;
        imageTransforms(imageTransformsIndex) = 7;
        actionsIndex = actionsIndex + 1;
        actions(actionsIndex) = 7;
    case 'rgb2gray'
        imageTransformsIndex = imageTransformsIndex + 1;
        imageTransforms(imageTransformsIndex) = 8;
        actionsIndex = actionsIndex + 1;
        actions(actionsIndex) = 8;
    case 'gray2rgb'
        imageTransformsIndex = imageTransformsIndex + 1;
        imageTransforms(imageTransformsIndex) = 9;
        actionsIndex = actionsIndex + 1;
        actions(actionsIndex) = 9;
    case 'rgb2ind'
        imageTransformsIndex = imageTransformsIndex + 1;
        imageTransforms(imageTransformsIndex) = 10;
        actionsIndex = actionsIndex + 1;
        actions(actionsIndex) = 10;
    case 'ind2rgb'
        imageTransformsIndex = imageTransformsIndex + 1;
        imageTransforms(imageTransformsIndex) = 11;
        actionsIndex = actionsIndex + 1;
        actions(actionsIndex) = 11;
end

myReshape(handles);

function uipanel8_SelectionChangeFcn(hObject, eventdata, handles)

function uipanel8_CreateFcn(hObject, eventdata, handles)

function radiobutton1_CreateFcn(hObject, eventdata, handles)

function radiobutton2_CreateFcn(hObject, eventdata, handles)

function radiobutton3_CreateFcn(hObject, eventdata, handles)

function radiobutton4_CreateFcn(hObject, eventdata, handles)

function radiobutton5_CreateFcn(hObject, eventdata, handles)

function radiobutton6_CreateFcn(hObject, eventdata, handles)

function figure1_CreateFcn(hObject, eventdata, handles)

clear all;
clc;


function pushbutton29_Callback(hObject, eventdata, handles)

global isMapped;
isMapped = 0;
myReshape(handles);


function checkbox6_Callback(hObject, eventdata, handles)

myReshape(handles);

function checkbox7_Callback(hObject, eventdata, handles)

myReshape(handles);



function edit15_Callback(hObject, eventdata, handles)

global actions;
global actionsIndex;
global width;
global height;
global whIndex;

h = str2double(get(handles.edit15, 'string'));
w = str2double(get(handles.edit16, 'string'));
if (~isempty(w) && ~isempty(h))
    if(h<6000 || w<6000)
        whIndex = whIndex + 1;
        actionsIndex = actionsIndex + 1;
        actions(actionsIndex) = 12;
        width(whIndex) = w;
        height(whIndex) = h;
        myReshape(handles);
    end
end

function edit15_CreateFcn(hObject, eventdata, handles)

if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit16_Callback(hObject, eventdata, handles)

global actions;
global actionsIndex;
global width;
global height;
global whIndex;

h = str2double(get(handles.edit15, 'string'));
w = str2double(get(handles.edit16, 'string'));
if (~isempty(w) && ~isempty(h))
    if(h<6000 || w<6000)
        whIndex = whIndex + 1;
        actionsIndex = actionsIndex + 1;
        actions(actionsIndex) = 12;
        width(whIndex) = w;
        height(whIndex) = h;
        myReshape(handles);
    end
end

function edit16_CreateFcn(hObject, eventdata, handles)

if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
