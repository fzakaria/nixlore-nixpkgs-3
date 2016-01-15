From: "flosse" <flosse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FreeCAD build fails
Date: Fri, 15 Jan 2016 10:19:30 +0000
Message-ID: <12401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12401
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And this is the cause:

`fatal error: Eigen/LeastSquares: No such file or directory
 # include <Eigen/LeastSquares>`

see https://hydra.nixos.org/job/nixpkgs/trunk/freecad.x86_64-linux

@viric do you have an idea how to fix that?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12401
