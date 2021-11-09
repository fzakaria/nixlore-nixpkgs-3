From: "bratorange" <bratorange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox "Kernel driver not accessible"
Date: Tue, 09 Nov 2021 22:58:23 +0000
Message-ID: <76108.c964620861@nixpkgs.nixlore.dev>
In-Reply-To: <76108@nixpkgs.nixlore.dev>
References: <76108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76108#issuecomment-964620861
X-GitHub-Login: bratorange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The solution @matt-snider described worked for me - simply remove it from "environment.systemPackages" and tada.wav

OP posted that he had already taken this measure.

> I found out an interesting thing VirtualBoxVM (not VirtualBox) works fine.
> 
> whereis VirtualBox VirtualBox: /nix/store/3a2v194b1izyvyrv827k3nd1ll2lrynf-system-path/bin/VirtualBox
> 
> whereis VirtualBoxVM VirtualBoxVM: /run/wrappers/wrappers.CdINDHDJKF/VirtualBoxVM.real /run/wrappers/wrappers.CdINDHDJKF/VirtualBoxVM

The same worked for me but, the gui wouldn't work. Could this get some attention again? For me atleast the issue still persists.
