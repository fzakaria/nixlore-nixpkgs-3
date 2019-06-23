From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Parallel building of sqlite does not necessarily build
Date: Sun, 23 Jun 2019 07:28:31 +0000
Message-ID: <63157.c504727433@nixpkgs.nixlore.dev>
In-Reply-To: <63157@nixpkgs.nixlore.dev>
References: <63157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63157#issuecomment-504727433
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's disabled in 2a3488a (currently in staging-next branch, soon to get in master).

_This wouldn't reproduce for me on a few tries with 16-threaded Ryzen, but that doesn't really need to mean anything._
