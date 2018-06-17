From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNUTls not building
Date: Sun, 17 Jun 2018 08:03:13 +0000
Message-ID: <42092.c397862072@nixpkgs.nixlore.dev>
In-Reply-To: <42092@nixpkgs.nixlore.dev>
References: <42092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42092#issuecomment-397862072
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I don't know what's different.  When I build your exact config on eae4965117a, I'm still getting different derivation hashes than you in the log.  I also get everything from the binary cache &ndash; you did not, clearly because of the different hashes.
