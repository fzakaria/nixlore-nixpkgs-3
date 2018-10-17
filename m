From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Unity3D: 5.6.1 -> 2017.4.10
Date: Wed, 17 Oct 2018 22:02:12 +0000
Message-ID: <48643.c430805435@nixpkgs.nixlore.dev>
In-Reply-To: <48643@nixpkgs.nixlore.dev>
References: <48643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48643#issuecomment-430805435
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sandboxing on:
```
RPATH of binary /nix/store/s68wgn2fg3sa2k4glv46zx6gc3idww22-unity-editor-2017.4.10xf1/opt/Unity/Editor/Data/Tools/libRL.so contains a forbidden reference to /build
```
-------
You can remove these lines:
https://github.com/NixOS/nixpkgs/blob/7c85d2bc14345b392856128d8840c1e46a4b97ed/pkgs/development/tools/unity3d/default.nix#L39-L42
