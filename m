From: "Hinidu" <Hinidu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Unity3D: 5.6.1 -> 2017.4.10
Date: Thu, 18 Oct 2018 13:24:34 +0000
Message-ID: <48643.c431006858@nixpkgs.nixlore.dev>
In-Reply-To: <48643@nixpkgs.nixlore.dev>
References: <48643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48643#issuecomment-431006858
X-GitHub-Login: Hinidu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Same error with sandboxing:
> 
> ```
> RPATH of binary /nix/store/s68wgn2fg3sa2k4glv46zx6gc3idww22-unity-editor-2017.4.10xf1/opt/Unity/Editor/Data/Tools/libRL.so contains a forbidden reference to /build
> ```

Strange, I don't see anything like this in `RPATH` of this library. I will try to use sandbox myself.
