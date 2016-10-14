From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sakura from unstable channel: SIGSEGV on start
Date: Fri, 14 Oct 2016 07:40:13 +0000
Message-ID: <16584.c253731019@nixpkgs.nixlore.dev>
In-Reply-To: <16584@nixpkgs.nixlore.dev>
References: <16584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16584#issuecomment-253731019
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unable to reproduce it with current unstable
on master, it locks up in cf2_interpT2CharString(freetype) with 100% cpu usage
