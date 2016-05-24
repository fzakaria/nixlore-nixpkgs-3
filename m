From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Semantically tag CVE patches
Date: Tue, 24 May 2016 09:36:23 +0000
Message-ID: <15660.c221216954@nixpkgs.nixlore.dev>
In-Reply-To: <15660@nixpkgs.nixlore.dev>
References: <15660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15660#issuecomment-221216954
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- There were some cases when a CVE patch turns out not to fix the CVE completely, but that's probably rare enough to disregard for this purpose.
- Speaking of vulnix, it seems to want to work with _store paths_ and not expressions, which brings some additional complications. For example, we would probably have to store the list somewhere in each output.
