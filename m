From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meshlab: use upstream desktop file
Date: Wed, 30 Dec 2026 02:51:32 +0000
Message-ID: <609243.r6554563834@nixpkgs.nixlore.dev>
In-Reply-To: <609243@nixpkgs.nixlore.dev>
References: <609243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609243#pullrequestreview-6554563834
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
> cat results/meshlab-x86_64-linux/share/applications/meshlab.desktop 
[Desktop Entry]
Version=1.0
Type=Application
Name=MeshLab
GenericName=Mesh processing
Comment=View and process meshes
Exec=meshlab %F
Icon=meshlab
Terminal=false
MimeType=model/mesh;application/x-3ds;image/x-3ds;model/x-ply;application/sla;model/x-quad-object;model/x-geomview-off;application/x-cyclone-ptx;application/x-vmi;application/x-bre;model/vnd.collada+xml;model/openctm;application/x-expe-binary;application/x-expe-ascii;application/x-xyz;application/x-gts;chemical/x-pdb;application/x-tri;application/x-asc;model/x3d+xml;model/x3d+vrml;model/vrml;model/u3d;model/idtf;
Categories=Graphics;3DGraphics;Viewer;Qt;
Name[en_US]=MeshLab
PrefersNonDefaultGPU=true
```

Reviewed-by: yzx9 <yzx9@users.noreply.github.com>
