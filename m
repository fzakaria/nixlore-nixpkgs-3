From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable debug symbols for all packages
Date: Fri, 14 Sep 2018 12:12:40 +0000
Message-ID: <18530.c421339714@nixpkgs.nixlore.dev>
In-Reply-To: <18530@nixpkgs.nixlore.dev>
References: <18530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18530#issuecomment-421339714
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not difficult, but I think it would be over-optimistic.  Standard stdenv is still used in many derivations that don't produce (c-style) binaries.
