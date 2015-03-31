From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: notmuch: revert 6258728, move sourceRoot setting to top-level
Date: Tue, 31 Mar 2015 08:06:46 +0000
Message-ID: <7102.c87989093@nixpkgs.nixlore.dev>
In-Reply-To: <7102@nixpkgs.nixlore.dev>
References: <7102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7102#issuecomment-87989093
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Why not use `sourceRoot = "${pkgs.notmuch.name}/bindings/python";` directly? Picking the `.name` attribute is even used in the very same package.~~

EDIT: sorry, I didn't read the commit message.
