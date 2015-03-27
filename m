From: "m-a-t" <m-a-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lsof-4.87 fails on Mac OS X 10.9
Date: Fri, 27 Mar 2015 20:32:37 +0000
Message-ID: <4778.c87079977@nixpkgs.nixlore.dev>
In-Reply-To: <4778@nixpkgs.nixlore.dev>
References: <4778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4778#issuecomment-87079977
X-GitHub-Login: m-a-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the tip, I will check if this was the reason. But where in the documentation it says that Xcode is a dependency to use nix on Mac OS X? I found not a single sentence on https://nixos.org/nix/about.html, nor https://nixos.org/nix/download.html, nor https://nixos.org/nix/manual/#chap-quick-start that this might be the case. It is kind of ironic that a dependency manager fails to specify its dependencies :-)
