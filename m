From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sakura from unstable channel: SIGSEGV on start
Date: Fri, 14 Oct 2016 09:07:13 +0000
Message-ID: <16584.c253747859@nixpkgs.nixlore.dev>
In-Reply-To: <16584@nixpkgs.nixlore.dev>
References: <16584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16584#issuecomment-253747859
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gist.github.com/cleverca22/896c6cd9f5276ac06d77893dd4de7fe5

it looks like term->border is null, no idea why though
