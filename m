From: "techhazard" <techhazard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add disk type storage to libvirt
Date: Tue, 11 Apr 2017 14:08:53 +0000
Message-ID: <24822.c293274925@nixpkgs.nixlore.dev>
In-Reply-To: <24822@nixpkgs.nixlore.dev>
References: <24822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24822#issuecomment-293274925
X-GitHub-Login: techhazard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building on OSX but that requires setting `{ allowBroken = true; }` in `~/.config/nixpkgs/config.nix` due to something else being broken. Is it safe to assume libvirt works on linux only?  

@bjornfor I'll probably test it tonight
