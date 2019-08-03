From: "marcus7070" <marcus7070@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CadQuery, CQ-editor and cqparts
Date: Sat, 03 Aug 2019 05:22:29 +0000
Message-ID: <65830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65830
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

CadQuery is a Python package for generating Cad models. It's similar to OpenSCAD, except it uses Python instead of a limited scripting language and it uses the Opencascade kernel, meaning it offers the modelling features and performance of a professional CAD package. 

CQ-editor is a QT based graphical interface for CadQuery.
![](https://github.com/CadQuery/CQ-editor/raw/master/screenshots/screenshot3.png)

cqparts is a wrapper for CadQuery objects to create the traditional parts/assembly hierarchy of other CAD software. 

The developers strongly recommend installing through Anaconda, which [has been successfully used under NixOS](https://discourse.nixos.org/t/running-a-qt-application-that-has-been-installed-by-anaconda/3527). But it would be better if it was packaged with nix. 

**Metadata**

* homepage & source URLs:
  * [CadQuery](https://github.com/CadQuery/cadquery)
  * [CQ-editor](https://github.com/CadQuery/CQ-editor)
  * [cqparts](https://github.com/cqparts/cqparts)
* license: All Apache 2.0
* platforms: linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65830
