From: "PlumpMath" <PlumpMath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CadQuery, CQ-editor and cqparts
Date: Mon, 28 Oct 2019 07:18:05 +0000
Message-ID: <65830.c546821673@nixpkgs.nixlore.dev>
In-Reply-To: <65830@nixpkgs.nixlore.dev>
References: <65830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65830#issuecomment-546821673
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm;;; help me~*

>>> import cadquery
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/j5kki2qzj0svbhs5pw0fj0wydphl115w-python3-3.7.5-env/lib/python3.7/site-packages/cadquery/__init__.py", line 2, in <module>
    from .occ_impl.geom import Plane, BoundBox, Vector, Matrix
  File "/nix/store/j5kki2qzj0svbhs5pw0fj0wydphl115w-python3-3.7.5-env/lib/python3.7/site-packages/cadquery/occ_impl/geom.py", line 3, in <module>
    from OCC.Core.gp import gp_Vec, gp_Ax1, gp_Ax3, gp_Pnt, gp_Dir, gp_Trsf, gp, gp_XYZ
ModuleNotFoundError: No module named 'OCC.Core'
>>>
