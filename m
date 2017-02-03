From: "jekor" <jekor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-vm-tools: build vmhgfs-fuse
Date: Fri, 03 Feb 2017 02:27:29 +0000
Message-ID: <22364.c277147958@nixpkgs.nixlore.dev>
In-Reply-To: <22364@nixpkgs.nixlore.dev>
References: <22364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22364#issuecomment-277147958
X-GitHub-Login: jekor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module was not being built previously (`--without-kernel-modules` in the configure flags) and that hasn't changed, if that's what you're asking.
