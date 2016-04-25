From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bringing up aarch64 target
Date: Mon, 25 Apr 2016 07:14:38 +0000
Message-ID: <13042.c214175686@nixpkgs.nixlore.dev>
In-Reply-To: <13042@nixpkgs.nixlore.dev>
References: <13042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13042#issuecomment-214175686
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bobvanderlinden: that hack is most likely needed because of the fact that `stdenv.system` refers to the build system, not to the host. More on "unexpected meanings" during cross-compilation: https://github.com/NixOS/nixpkgs/issues/14965.
