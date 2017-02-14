From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: support Haskell Program Coverage (HPC)
Date: Tue, 14 Feb 2017 15:59:08 +0000
Message-ID: <22797.c279748774@nixpkgs.nixlore.dev>
In-Reply-To: <22797@nixpkgs.nixlore.dev>
References: <22797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22797#issuecomment-279748774
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the contents of `$out/share/hpc` of our [haskell-opencv](https://github.com/LumiGuide/haskell-opencv) library:

```
$ tree /nix/store/28yqmdbv9cywd3qdwydkrznmq0r05p38-opencv-0.0.0/share/hpc  
/nix/store/28yqmdbv9cywd3qdwydkrznmq0r05p38-opencv-0.0.0/share/hpc
├── dyn
│   ├── html
│   │   ├── doc-images-opencv
│   │   │   ├── hpc_index_alt.html
│   │   │   ├── hpc_index_exp.html
│   │   │   ├── hpc_index_fun.html
│   │   │   ├── hpc_index.html
│   │   │   └── opencv-0.0.0-8LmbVPDrwlZ4dJz0BSyr4n
│   │   │       ├── OpenCV.Calib3d.hs.html
│   │   │       ├── OpenCV.Core.ArrayOps.hs.html
│   │   │       ├── OpenCV.Core.Types.hs.html
│   │   │       ├── OpenCV.Core.Types.Mat.HMat.hs.html
│   │   │       ├── OpenCV.Core.Types.Mat.hs.html
│   │   │       ├── OpenCV.Core.Types.Mat.Repa.hs.html
│   │   │       ├── OpenCV.Core.Types.Matx.hs.html
│   │   │       ├── OpenCV.Core.Types.Point.hs.html
│   │   │       ├── OpenCV.Core.Types.Rect.hs.html
│   │   │       ├── OpenCV.Core.Types.Size.hs.html
│   │   │       ├── OpenCV.Core.Types.Vec.hs.html
│   │   │       ├── OpenCV.Exception.hs.html
│   │   │       ├── OpenCV.Features2d.hs.html
│   │   │       ├── OpenCV.HighGui.hs.html
│   │   │       ├── OpenCV.hs.html
│   │   │       ├── OpenCV.ImgCodecs.hs.html
│   │   │       ├── OpenCV.ImgProc.CascadeClassifier.hs.html
│   │   │       ├── OpenCV.ImgProc.ColorMaps.hs.html
│   │   │       ├── OpenCV.ImgProc.Drawing.hs.html
│   │   │       ├── OpenCV.ImgProc.FeatureDetection.hs.html
│   │   │       ├── OpenCV.ImgProc.GeometricImgTransform.hs.html
│   │   │       ├── OpenCV.ImgProc.ImgFiltering.hs.html
│   │   │       ├── OpenCV.ImgProc.MiscImgTransform.ColorCodes.hs.html
│   │   │       ├── OpenCV.ImgProc.MiscImgTransform.hs.html
│   │   │       ├── OpenCV.ImgProc.ObjectDetection.hs.html
│   │   │       ├── OpenCV.ImgProc.StructuralAnalysis.hs.html
│   │   │       ├── OpenCV.ImgProc.Types.hs.html
│   │   │       ├── OpenCV.Internal.Calib3d.Constants.hs.html
│   │   │       ├── OpenCV.Internal.C.Inline.hs.html
│   │   │       ├── OpenCV.Internal.Core.ArrayOps.hs.html
│   │   │       ├── OpenCV.Internal.Core.Types.Constants.hs.html
│   │   │       ├── OpenCV.Internal.Core.Types.hs.html
│   │   │       ├── OpenCV.Internal.Core.Types.Mat.Depth.hs.html
│   │   │       ├── OpenCV.Internal.Core.Types.Mat.HMat.hs.html
│   │   │       ├── OpenCV.Internal.Core.Types.Mat.hs.html
│   │   │       ├── OpenCV.Internal.Core.Types.Mat.Marshal.hs.html
│   │   │       ├── OpenCV.Internal.Core.Types.Mat.ToFrom.hs.html
│   │   │       ├── OpenCV.Internal.Core.Types.Matx.hs.html
│   │   │       ├── OpenCV.Internal.Core.Types.Matx.TH.hs.html
│   │   │       ├── OpenCV.Internal.Core.Types.Point.hs.html
│   │   │       ├── OpenCV.Internal.Core.Types.Point.TH.hs.html
│   │   │       ├── OpenCV.Internal.Core.Types.Rect.hs.html
│   │   │       ├── OpenCV.Internal.Core.Types.Rect.TH.hs.html
│   │   │       ├── OpenCV.Internal.Core.Types.Size.hs.html
│   │   │       ├── OpenCV.Internal.Core.Types.Size.TH.hs.html
│   │   │       ├── OpenCV.Internal.Core.Types.Vec.hs.html
│   │   │       ├── OpenCV.Internal.Core.Types.Vec.TH.hs.html
│   │   │       ├── OpenCV.Internal.C.PlacementNew.hs.html
│   │   │       ├── OpenCV.Internal.C.PlacementNew.TH.hs.html
│   │   │       ├── OpenCV.Internal.C.Types.hs.html
│   │   │       ├── OpenCV.Internal.Exception.hs.html
│   │   │       ├── OpenCV.Internal.hs.html
│   │   │       ├── OpenCV.Internal.ImgCodecs.hs.html
│   │   │       ├── OpenCV.Internal.ImgProc.MiscImgTransform.ColorCodes.hs.html
│   │   │       ├── OpenCV.Internal.ImgProc.MiscImgTransform.hs.html
│   │   │       ├── OpenCV.Internal.ImgProc.MiscImgTransform.TypeLevel.hs.html
│   │   │       ├── OpenCV.Internal.ImgProc.Types.hs.html
│   │   │       ├── OpenCV.Internal.Mutable.hs.html
│   │   │       ├── OpenCV.Internal.Photo.Constants.hs.html
│   │   │       ├── OpenCV.Internal.VideoIO.Constants.hs.html
│   │   │       ├── OpenCV.Internal.VideoIO.Types.hs.html
│   │   │       ├── OpenCV.JSON.hs.html
│   │   │       ├── OpenCV.Photo.hs.html
│   │   │       ├── OpenCV.TypeLevel.hs.html
│   │   │       ├── OpenCV.Unsafe.hs.html
│   │   │       ├── OpenCV.Video.hs.html
│   │   │       ├── OpenCV.VideoIO.Types.hs.html
│   │   │       ├── OpenCV.VideoIO.VideoCapture.hs.html
│   │   │       ├── OpenCV.VideoIO.VideoWriter.hs.html
│   │   │       └── OpenCV.Video.MotionAnalysis.hs.html
│   │   ├── opencv-0.0.0
│   │   │   ├── hpc_index_alt.html
│   │   │   ├── hpc_index_exp.html
│   │   │   ├── hpc_index_fun.html
│   │   │   ├── hpc_index.html
│   │   │   └── opencv-0.0.0-8LmbVPDrwlZ4dJz0BSyr4n
│   │   │       ├── OpenCV.Calib3d.hs.html
│   │   │       ├── OpenCV.Core.ArrayOps.hs.html
│   │   │       ├── OpenCV.Core.Types.hs.html
│   │   │       ├── OpenCV.Core.Types.Mat.HMat.hs.html
│   │   │       ├── OpenCV.Core.Types.Mat.hs.html
│   │   │       ├── OpenCV.Core.Types.Mat.Repa.hs.html
│   │   │       ├── OpenCV.Core.Types.Matx.hs.html
│   │   │       ├── OpenCV.Core.Types.Point.hs.html
│   │   │       ├── OpenCV.Core.Types.Rect.hs.html
│   │   │       ├── OpenCV.Core.Types.Size.hs.html
│   │   │       ├── OpenCV.Core.Types.Vec.hs.html
│   │   │       ├── OpenCV.Exception.hs.html
│   │   │       ├── OpenCV.Features2d.hs.html
│   │   │       ├── OpenCV.HighGui.hs.html
│   │   │       ├── OpenCV.hs.html
│   │   │       ├── OpenCV.ImgCodecs.hs.html
│   │   │       ├── OpenCV.ImgProc.CascadeClassifier.hs.html
│   │   │       ├── OpenCV.ImgProc.ColorMaps.hs.html
│   │   │       ├── OpenCV.ImgProc.Drawing.hs.html
│   │   │       ├── OpenCV.ImgProc.FeatureDetection.hs.html
│   │   │       ├── OpenCV.ImgProc.GeometricImgTransform.hs.html
│   │   │       ├── OpenCV.ImgProc.ImgFiltering.hs.html
│   │   │       ├── OpenCV.ImgProc.MiscImgTransform.ColorCodes.hs.html
│   │   │       ├── OpenCV.ImgProc.MiscImgTransform.hs.html
│   │   │       ├── OpenCV.ImgProc.ObjectDetection.hs.html
│   │   │       ├── OpenCV.ImgProc.StructuralAnalysis.hs.html
│   │   │       ├── OpenCV.ImgProc.Types.hs.html
│   │   │       ├── OpenCV.Internal.Calib3d.Constants.hs.html
│   │   │       ├── OpenCV.Internal.C.Inline.hs.html
│   │   │       ├── OpenCV.Internal.Core.ArrayOps.hs.html
│   │   │       ├── OpenCV.Internal.Core.Types.Constants.hs.html
│   │   │       ├── OpenCV.Internal.Core.Types.hs.html
│   │   │       ├── OpenCV.Internal.Core.Types.Mat.Depth.hs.html
│   │   │       ├── OpenCV.Internal.Core.Types.Mat.HMat.hs.html
│   │   │       ├── OpenCV.Internal.Core.Types.Mat.hs.html
│   │   │       ├── OpenCV.Internal.Core.Types.Mat.Marshal.hs.html
│   │   │       ├── OpenCV.Internal.Core.Types.Mat.ToFrom.hs.html
│   │   │       ├── OpenCV.Internal.Core.Types.Matx.hs.html
│   │   │       ├── OpenCV.Internal.Core.Types.Matx.TH.hs.html
│   │   │       ├── OpenCV.Internal.Core.Types.Point.hs.html
│   │   │       ├── OpenCV.Internal.Core.Types.Point.TH.hs.html
│   │   │       ├── OpenCV.Internal.Core.Types.Rect.hs.html
│   │   │       ├── OpenCV.Internal.Core.Types.Rect.TH.hs.html
│   │   │       ├── OpenCV.Internal.Core.Types.Size.hs.html
│   │   │       ├── OpenCV.Internal.Core.Types.Size.TH.hs.html
│   │   │       ├── OpenCV.Internal.Core.Types.Vec.hs.html
│   │   │       ├── OpenCV.Internal.Core.Types.Vec.TH.hs.html
│   │   │       ├── OpenCV.Internal.C.PlacementNew.hs.html
│   │   │       ├── OpenCV.Internal.C.PlacementNew.TH.hs.html
│   │   │       ├── OpenCV.Internal.C.Types.hs.html
│   │   │       ├── OpenCV.Internal.Exception.hs.html
│   │   │       ├── OpenCV.Internal.hs.html
│   │   │       ├── OpenCV.Internal.ImgCodecs.hs.html
│   │   │       ├── OpenCV.Internal.ImgProc.MiscImgTransform.ColorCodes.hs.html
│   │   │       ├── OpenCV.Internal.ImgProc.MiscImgTransform.hs.html
│   │   │       ├── OpenCV.Internal.ImgProc.MiscImgTransform.TypeLevel.hs.html
│   │   │       ├── OpenCV.Internal.ImgProc.Types.hs.html
│   │   │       ├── OpenCV.Internal.Mutable.hs.html
│   │   │       ├── OpenCV.Internal.Photo.Constants.hs.html
│   │   │       ├── OpenCV.Internal.VideoIO.Constants.hs.html
│   │   │       ├── OpenCV.Internal.VideoIO.Types.hs.html
│   │   │       ├── OpenCV.JSON.hs.html
│   │   │       ├── OpenCV.Photo.hs.html
│   │   │       ├── OpenCV.TypeLevel.hs.html
│   │   │       ├── OpenCV.Unsafe.hs.html
│   │   │       ├── OpenCV.Video.hs.html
│   │   │       ├── OpenCV.VideoIO.Types.hs.html
│   │   │       ├── OpenCV.VideoIO.VideoCapture.hs.html
│   │   │       ├── OpenCV.VideoIO.VideoWriter.hs.html
│   │   │       └── OpenCV.Video.MotionAnalysis.hs.html
│   │   └── test-opencv
│   │       ├── hpc_index_alt.html
│   │       ├── hpc_index_exp.html
│   │       ├── hpc_index_fun.html
│   │       ├── hpc_index.html
│   │       └── opencv-0.0.0-8LmbVPDrwlZ4dJz0BSyr4n
│   │           ├── OpenCV.Calib3d.hs.html
│   │           ├── OpenCV.Core.ArrayOps.hs.html
│   │           ├── OpenCV.Core.Types.hs.html
│   │           ├── OpenCV.Core.Types.Mat.HMat.hs.html
│   │           ├── OpenCV.Core.Types.Mat.hs.html
│   │           ├── OpenCV.Core.Types.Mat.Repa.hs.html
│   │           ├── OpenCV.Core.Types.Matx.hs.html
│   │           ├── OpenCV.Core.Types.Point.hs.html
│   │           ├── OpenCV.Core.Types.Rect.hs.html
│   │           ├── OpenCV.Core.Types.Size.hs.html
│   │           ├── OpenCV.Core.Types.Vec.hs.html
│   │           ├── OpenCV.Exception.hs.html
│   │           ├── OpenCV.Features2d.hs.html
│   │           ├── OpenCV.HighGui.hs.html
│   │           ├── OpenCV.hs.html
│   │           ├── OpenCV.ImgCodecs.hs.html
│   │           ├── OpenCV.ImgProc.CascadeClassifier.hs.html
│   │           ├── OpenCV.ImgProc.ColorMaps.hs.html
│   │           ├── OpenCV.ImgProc.Drawing.hs.html
│   │           ├── OpenCV.ImgProc.FeatureDetection.hs.html
│   │           ├── OpenCV.ImgProc.GeometricImgTransform.hs.html
│   │           ├── OpenCV.ImgProc.ImgFiltering.hs.html
│   │           ├── OpenCV.ImgProc.MiscImgTransform.ColorCodes.hs.html
│   │           ├── OpenCV.ImgProc.MiscImgTransform.hs.html
│   │           ├── OpenCV.ImgProc.ObjectDetection.hs.html
│   │           ├── OpenCV.ImgProc.StructuralAnalysis.hs.html
│   │           ├── OpenCV.ImgProc.Types.hs.html
│   │           ├── OpenCV.Internal.Calib3d.Constants.hs.html
│   │           ├── OpenCV.Internal.C.Inline.hs.html
│   │           ├── OpenCV.Internal.Core.ArrayOps.hs.html
│   │           ├── OpenCV.Internal.Core.Types.Constants.hs.html
│   │           ├── OpenCV.Internal.Core.Types.hs.html
│   │           ├── OpenCV.Internal.Core.Types.Mat.Depth.hs.html
│   │           ├── OpenCV.Internal.Core.Types.Mat.HMat.hs.html
│   │           ├── OpenCV.Internal.Core.Types.Mat.hs.html
│   │           ├── OpenCV.Internal.Core.Types.Mat.Marshal.hs.html
│   │           ├── OpenCV.Internal.Core.Types.Mat.ToFrom.hs.html
│   │           ├── OpenCV.Internal.Core.Types.Matx.hs.html
│   │           ├── OpenCV.Internal.Core.Types.Matx.TH.hs.html
│   │           ├── OpenCV.Internal.Core.Types.Point.hs.html
│   │           ├── OpenCV.Internal.Core.Types.Point.TH.hs.html
│   │           ├── OpenCV.Internal.Core.Types.Rect.hs.html
│   │           ├── OpenCV.Internal.Core.Types.Rect.TH.hs.html
│   │           ├── OpenCV.Internal.Core.Types.Size.hs.html
│   │           ├── OpenCV.Internal.Core.Types.Size.TH.hs.html
│   │           ├── OpenCV.Internal.Core.Types.Vec.hs.html
│   │           ├── OpenCV.Internal.Core.Types.Vec.TH.hs.html
│   │           ├── OpenCV.Internal.C.PlacementNew.hs.html
│   │           ├── OpenCV.Internal.C.PlacementNew.TH.hs.html
│   │           ├── OpenCV.Internal.C.Types.hs.html
│   │           ├── OpenCV.Internal.Exception.hs.html
│   │           ├── OpenCV.Internal.hs.html
│   │           ├── OpenCV.Internal.ImgCodecs.hs.html
│   │           ├── OpenCV.Internal.ImgProc.MiscImgTransform.ColorCodes.hs.html
│   │           ├── OpenCV.Internal.ImgProc.MiscImgTransform.hs.html
│   │           ├── OpenCV.Internal.ImgProc.MiscImgTransform.TypeLevel.hs.html
│   │           ├── OpenCV.Internal.ImgProc.Types.hs.html
│   │           ├── OpenCV.Internal.Mutable.hs.html
│   │           ├── OpenCV.Internal.Photo.Constants.hs.html
│   │           ├── OpenCV.Internal.VideoIO.Constants.hs.html
│   │           ├── OpenCV.Internal.VideoIO.Types.hs.html
│   │           ├── OpenCV.JSON.hs.html
│   │           ├── OpenCV.Photo.hs.html
│   │           ├── OpenCV.TypeLevel.hs.html
│   │           ├── OpenCV.Unsafe.hs.html
│   │           ├── OpenCV.Video.hs.html
│   │           ├── OpenCV.VideoIO.Types.hs.html
│   │           ├── OpenCV.VideoIO.VideoCapture.hs.html
│   │           ├── OpenCV.VideoIO.VideoWriter.hs.html
│   │           └── OpenCV.Video.MotionAnalysis.hs.html
│   ├── mix
│   │   ├── doc-images-opencv
│   │   │   ├── ExampleExtractor.mix
│   │   │   ├── Language.Haskell.Meta.Syntax.Translate.mix
│   │   │   └── Main.mix
│   │   ├── opencv-0.0.0
│   │   │   └── opencv-0.0.0-8LmbVPDrwlZ4dJz0BSyr4n
│   │   │       ├── OpenCV.Calib3d.mix
│   │   │       ├── OpenCV.Core.ArrayOps.mix
│   │   │       ├── OpenCV.Core.Types.Mat.HMat.mix
│   │   │       ├── OpenCV.Core.Types.Mat.mix
│   │   │       ├── OpenCV.Core.Types.Mat.Repa.mix
│   │   │       ├── OpenCV.Core.Types.Matx.mix
│   │   │       ├── OpenCV.Core.Types.mix
│   │   │       ├── OpenCV.Core.Types.Point.mix
│   │   │       ├── OpenCV.Core.Types.Rect.mix
│   │   │       ├── OpenCV.Core.Types.Size.mix
│   │   │       ├── OpenCV.Core.Types.Vec.mix
│   │   │       ├── OpenCV.Exception.mix
│   │   │       ├── OpenCV.Features2d.mix
│   │   │       ├── OpenCV.HighGui.mix
│   │   │       ├── OpenCV.ImgCodecs.mix
│   │   │       ├── OpenCV.ImgProc.CascadeClassifier.mix
│   │   │       ├── OpenCV.ImgProc.ColorMaps.mix
│   │   │       ├── OpenCV.ImgProc.Drawing.mix
│   │   │       ├── OpenCV.ImgProc.FeatureDetection.mix
│   │   │       ├── OpenCV.ImgProc.GeometricImgTransform.mix
│   │   │       ├── OpenCV.ImgProc.ImgFiltering.mix
│   │   │       ├── OpenCV.ImgProc.MiscImgTransform.ColorCodes.mix
│   │   │       ├── OpenCV.ImgProc.MiscImgTransform.mix
│   │   │       ├── OpenCV.ImgProc.ObjectDetection.mix
│   │   │       ├── OpenCV.ImgProc.StructuralAnalysis.mix
│   │   │       ├── OpenCV.ImgProc.Types.mix
│   │   │       ├── OpenCV.Internal.Calib3d.Constants.mix
│   │   │       ├── OpenCV.Internal.C.Inline.mix
│   │   │       ├── OpenCV.Internal.Core.ArrayOps.mix
│   │   │       ├── OpenCV.Internal.Core.Types.Constants.mix
│   │   │       ├── OpenCV.Internal.Core.Types.Mat.Depth.mix
│   │   │       ├── OpenCV.Internal.Core.Types.Mat.HMat.mix
│   │   │       ├── OpenCV.Internal.Core.Types.Mat.Marshal.mix
│   │   │       ├── OpenCV.Internal.Core.Types.Mat.mix
│   │   │       ├── OpenCV.Internal.Core.Types.Mat.ToFrom.mix
│   │   │       ├── OpenCV.Internal.Core.Types.Matx.mix
│   │   │       ├── OpenCV.Internal.Core.Types.Matx.TH.mix
│   │   │       ├── OpenCV.Internal.Core.Types.mix
│   │   │       ├── OpenCV.Internal.Core.Types.Point.mix
│   │   │       ├── OpenCV.Internal.Core.Types.Point.TH.mix
│   │   │       ├── OpenCV.Internal.Core.Types.Rect.mix
│   │   │       ├── OpenCV.Internal.Core.Types.Rect.TH.mix
│   │   │       ├── OpenCV.Internal.Core.Types.Size.mix
│   │   │       ├── OpenCV.Internal.Core.Types.Size.TH.mix
│   │   │       ├── OpenCV.Internal.Core.Types.Vec.mix
│   │   │       ├── OpenCV.Internal.Core.Types.Vec.TH.mix
│   │   │       ├── OpenCV.Internal.C.PlacementNew.mix
│   │   │       ├── OpenCV.Internal.C.PlacementNew.TH.mix
│   │   │       ├── OpenCV.Internal.C.Types.mix
│   │   │       ├── OpenCV.Internal.Exception.mix
│   │   │       ├── OpenCV.Internal.ImgCodecs.mix
│   │   │       ├── OpenCV.Internal.ImgProc.MiscImgTransform.ColorCodes.mix
│   │   │       ├── OpenCV.Internal.ImgProc.MiscImgTransform.mix
│   │   │       ├── OpenCV.Internal.ImgProc.MiscImgTransform.TypeLevel.mix
│   │   │       ├── OpenCV.Internal.ImgProc.Types.mix
│   │   │       ├── OpenCV.Internal.mix
│   │   │       ├── OpenCV.Internal.Mutable.mix
│   │   │       ├── OpenCV.Internal.Photo.Constants.mix
│   │   │       ├── OpenCV.Internal.VideoIO.Constants.mix
│   │   │       ├── OpenCV.Internal.VideoIO.Types.mix
│   │   │       ├── OpenCV.JSON.mix
│   │   │       ├── OpenCV.mix
│   │   │       ├── OpenCV.Photo.mix
│   │   │       ├── OpenCV.TypeLevel.mix
│   │   │       ├── OpenCV.Unsafe.mix
│   │   │       ├── OpenCV.VideoIO.Types.mix
│   │   │       ├── OpenCV.VideoIO.VideoCapture.mix
│   │   │       ├── OpenCV.VideoIO.VideoWriter.mix
│   │   │       ├── OpenCV.Video.mix
│   │   │       └── OpenCV.Video.MotionAnalysis.mix
│   │   └── test-opencv
│   │       └── Main.mix
│   └── tix
│       ├── doc-images-opencv
│       │   └── doc-images-opencv.tix
│       ├── opencv-0.0.0
│       │   └── opencv-0.0.0.tix
│       └── test-opencv
│           └── test-opencv.tix
└── vanilla
    └── mix
        └── opencv-0.0.0
            └── opencv-0.0.0-8LmbVPDrwlZ4dJz0BSyr4n
                ├── OpenCV.Calib3d.mix
                ├── OpenCV.Core.ArrayOps.mix
                ├── OpenCV.Core.Types.Mat.HMat.mix
                ├── OpenCV.Core.Types.Mat.mix
                ├── OpenCV.Core.Types.Mat.Repa.mix
                ├── OpenCV.Core.Types.Matx.mix
                ├── OpenCV.Core.Types.mix
                ├── OpenCV.Core.Types.Point.mix
                ├── OpenCV.Core.Types.Rect.mix
                ├── OpenCV.Core.Types.Size.mix
                ├── OpenCV.Core.Types.Vec.mix
                ├── OpenCV.Exception.mix
                ├── OpenCV.Features2d.mix
                ├── OpenCV.HighGui.mix
                ├── OpenCV.ImgCodecs.mix
                ├── OpenCV.ImgProc.CascadeClassifier.mix
                ├── OpenCV.ImgProc.ColorMaps.mix
                ├── OpenCV.ImgProc.Drawing.mix
                ├── OpenCV.ImgProc.FeatureDetection.mix
                ├── OpenCV.ImgProc.GeometricImgTransform.mix
                ├── OpenCV.ImgProc.ImgFiltering.mix
                ├── OpenCV.ImgProc.MiscImgTransform.ColorCodes.mix
                ├── OpenCV.ImgProc.MiscImgTransform.mix
                ├── OpenCV.ImgProc.ObjectDetection.mix
                ├── OpenCV.ImgProc.StructuralAnalysis.mix
                ├── OpenCV.ImgProc.Types.mix
                ├── OpenCV.Internal.Calib3d.Constants.mix
                ├── OpenCV.Internal.C.Inline.mix
                ├── OpenCV.Internal.Core.ArrayOps.mix
                ├── OpenCV.Internal.Core.Types.Constants.mix
                ├── OpenCV.Internal.Core.Types.Mat.Depth.mix
                ├── OpenCV.Internal.Core.Types.Mat.HMat.mix
                ├── OpenCV.Internal.Core.Types.Mat.Marshal.mix
                ├── OpenCV.Internal.Core.Types.Mat.mix
                ├── OpenCV.Internal.Core.Types.Mat.ToFrom.mix
                ├── OpenCV.Internal.Core.Types.Matx.mix
                ├── OpenCV.Internal.Core.Types.Matx.TH.mix
                ├── OpenCV.Internal.Core.Types.mix
                ├── OpenCV.Internal.Core.Types.Point.mix
                ├── OpenCV.Internal.Core.Types.Point.TH.mix
                ├── OpenCV.Internal.Core.Types.Rect.mix
                ├── OpenCV.Internal.Core.Types.Rect.TH.mix
                ├── OpenCV.Internal.Core.Types.Size.mix
                ├── OpenCV.Internal.Core.Types.Size.TH.mix
                ├── OpenCV.Internal.Core.Types.Vec.mix
                ├── OpenCV.Internal.Core.Types.Vec.TH.mix
                ├── OpenCV.Internal.C.PlacementNew.mix
                ├── OpenCV.Internal.C.PlacementNew.TH.mix
                ├── OpenCV.Internal.C.Types.mix
                ├── OpenCV.Internal.Exception.mix
                ├── OpenCV.Internal.ImgCodecs.mix
                ├── OpenCV.Internal.ImgProc.MiscImgTransform.ColorCodes.mix
                ├── OpenCV.Internal.ImgProc.MiscImgTransform.mix
                ├── OpenCV.Internal.ImgProc.MiscImgTransform.TypeLevel.mix
                ├── OpenCV.Internal.ImgProc.Types.mix
                ├── OpenCV.Internal.mix
                ├── OpenCV.Internal.Mutable.mix
                ├── OpenCV.Internal.Photo.Constants.mix
                ├── OpenCV.Internal.VideoIO.Constants.mix
                ├── OpenCV.Internal.VideoIO.Types.mix
                ├── OpenCV.JSON.mix
                ├── OpenCV.mix
                ├── OpenCV.Photo.mix
                ├── OpenCV.TypeLevel.mix
                ├── OpenCV.Unsafe.mix
                ├── OpenCV.VideoIO.Types.mix
                ├── OpenCV.VideoIO.VideoCapture.mix
                ├── OpenCV.VideoIO.VideoWriter.mix
                ├── OpenCV.Video.mix
                └── OpenCV.Video.MotionAnalysis.mix

21 directories, 369 files
```

Disk usage:

```
$ du -chs /nix/store/28yqmdbv9cywd3qdwydkrznmq0r05p38-opencv-0.0.0/share/hpc 
6.7M	/nix/store/28yqmdbv9cywd3qdwydkrznmq0r05p38-opencv-0.0.0/share/hpc
6.7M	total
```
