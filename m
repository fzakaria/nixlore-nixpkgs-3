From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update cogl to 1.9.6
Date: Fri, 06 Dec 2013 12:41:16 +0000
Message-ID: <1335.c29987163@nixpkgs.nixlore.dev>
In-Reply-To: <1335@nixpkgs.nixlore.dev>
References: <1335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1335#issuecomment-29987163
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vcuncat, 

Your version of clutter fails here with this log : 
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking for ANSI C header files... (cached) yes
checking for pkg-config... /nix/store/sjg0j92drrip1pch65srsxa9jw0zq4g6-pkg-config-0.23/bin/pkg-config
checking pkg-config is at least version 0.16... yes
checking for GLIB - version >= 2.37.3... no
**\* Could not run GLIB test program, checking why...
**\* The test program failed to compile or link. See the file config.log for the
**\* exact error that occured. This usually means GLIB is incorrectly installed.
configure: error: glib-2.0 is required
builder for `/nix/store/828kk5796qd5nfal5772hh3nsp76p9j3-clutter-1.16.2.drv' failed with e
