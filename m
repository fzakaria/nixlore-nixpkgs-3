From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mono50 doesn't include msbuild
Date: Mon, 05 Feb 2018 21:46:26 +0000
Message-ID: <29817.c363232197@nixpkgs.nixlore.dev>
In-Reply-To: <29817@nixpkgs.nixlore.dev>
References: <29817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29817#issuecomment-363232197
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We now have mono 5.4 in nixpkgs, but still no msbuild. From what I've been able to glean, `xbuild` is deprecated, but `msbuild` is still not bundled with the mono distribution. It's not clear to me how one is supposed to go from zero to a mono distribution with `msbuild` included but perhaps someone else knows? @kuznero?
