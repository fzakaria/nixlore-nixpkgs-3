From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: no package for powerDNS
Date: Sun, 19 Mar 2017 14:22:14 +0000
Message-ID: <18703.c287619908@nixpkgs.nixlore.dev>
In-Reply-To: <18703@nixpkgs.nixlore.dev>
References: <18703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18703#issuecomment-287619908
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not enough by itself.  You need to "multiplex" between them in some way (e.g. one forwarding to the other), as without inspecting the message you typically don't know if it's for one or the other.
