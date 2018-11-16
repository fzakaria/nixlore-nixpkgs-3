From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: add ctest support to setup hook
Date: Fri, 16 Nov 2018 01:42:22 +0000
Message-ID: <50323.c439252839@nixpkgs.nixlore.dev>
In-Reply-To: <50323@nixpkgs.nixlore.dev>
References: <50323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50323#issuecomment-439252839
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Ninja does not depend on python. I have seen projects that ship a single static executable of it to bootstrap their project
* this benchmark looks rather synthetic to me, when I add `ninja` to neovim the build takes 22.943 instead of 26.484, this is a 15 % percent speedup over the whole build.
