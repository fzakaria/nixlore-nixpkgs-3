From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox is slower than firefox-bin
Date: Thu, 07 Oct 2021 14:14:20 +0000
Message-ID: <76484.c937835180@nixpkgs.nixlore.dev>
In-Reply-To: <76484@nixpkgs.nixlore.dev>
References: <76484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76484#issuecomment-937835180
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current problem is that we either need to use (and maintain) a rust compiler that is compatible with the profiles Mozilla generates or generate our own.

Everything else is pretty much in place already.
