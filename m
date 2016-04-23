From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rtl8723bs: improved build and split off firmware
Date: Sat, 23 Apr 2016 06:22:25 +0000
Message-ID: <14896.c213673707@nixpkgs.nixlore.dev>
In-Reply-To: <14896@nixpkgs.nixlore.dev>
References: <14896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14896#issuecomment-213673707
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build is failing because the kernel compilation is pushing the build time past the limit. I tried rebasing to a released (and presumably cached) commit, to no avail. I don't understand what is triggering the full kernel rebuild.

How do I avoid the kernel rebuild but test the module build?
