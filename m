From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rename hardware.opengl.videoDrivers back to services.xserver.videoDrivers
Date: Thu, 24 Apr 2014 22:44:53 +0000
Message-ID: <2379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2379
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new name is just wrong: the values set an X11 driver, which _might_ imply some OpenGL configuration (e.g. for the `cirrus` X11 driver we use Mesa).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2379
