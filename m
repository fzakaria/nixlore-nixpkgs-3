From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnutls: "Error setting the x509 trust file"
Date: Sat, 13 Jun 2015 16:39:22 +0000
Message-ID: <8321.c111727952@nixpkgs.nixlore.dev>
In-Reply-To: <8321@nixpkgs.nixlore.dev>
References: <8321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8321#issuecomment-111727952
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be fixed by #8121, though it's only in the staging branch ATM (due to having nontrivial rebuild impact).
