From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: no package for powerDNS
Date: Sun, 19 Mar 2017 14:11:52 +0000
Message-ID: <18703.c287619307@nixpkgs.nixlore.dev>
In-Reply-To: <18703@nixpkgs.nixlore.dev>
References: <18703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18703#issuecomment-287619307
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not a problem, it just seems an unusual setup to have both on a single machine.  Note: modern implementations are typically separate for the auth. and recursor (possibly sharing some common code through a library).
