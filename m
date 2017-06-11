From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium won't start under hardened profile
Date: Sun, 11 Jun 2017 11:34:13 +0000
Message-ID: <26511.c307623611@nixpkgs.nixlore.dev>
In-Reply-To: <26511@nixpkgs.nixlore.dev>
References: <26511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26511#issuecomment-307623611
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re: selinux, I believe it is compiled in but disabled by default. One problem with label based mac is that NARs don't store xattrs, so you'd have to relabel stuff all the time (which also meshes poorly with read-only stores).

EDIT: not necessarily a complete show stopper ofc but makes it a little bit more of a hassle to use than on traditional distros.
