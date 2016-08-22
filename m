From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing man pages
Date: Mon, 22 Aug 2016 05:40:17 +0000
Message-ID: <11501.c241319103@nixpkgs.nixlore.dev>
In-Reply-To: <11501@nixpkgs.nixlore.dev>
References: <11501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11501#issuecomment-241319103
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i was also doing some arch linting for armv6 vs armv7 stuff
https://gist.github.com/cleverca22/eb2dad0edfed3cce93dc540e7561a795

the problem i had is that if you build an armv6 openssl on v7 capable cpu, v7 opcodes leak into the resulting binary
