From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add the FQDN and hostname to /etc/hosts
Date: Mon, 25 May 2020 13:40:52 +0000
Message-ID: <76542.c633578477@nixpkgs.nixlore.dev>
In-Reply-To: <76542@nixpkgs.nixlore.dev>
References: <76542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76542#issuecomment-633578477
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Names _starting_ with an underscore can have special meanings, so it seems actually better to disallow those.

EDIT: Personally, I'd be relatively strict, but probably tolerate underscores inside words (not on first char; for the last char I don't care whether we allow underscore and/or dash).  But no hard opinion ATM, in any case.
