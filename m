From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firejail [Error: the sandbox is not setuid root]
Date: Sat, 04 Jun 2016 17:16:10 +0000
Message-ID: <15970.c223767127@nixpkgs.nixlore.dev>
In-Reply-To: <15970@nixpkgs.nixlore.dev>
References: <15970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15970#issuecomment-223767127
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danykey you could start out by using `firejail --noprofile` and incrementally add restrictions to figure out where it breaks.
