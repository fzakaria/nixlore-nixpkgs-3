From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bad doc output
Date: Wed, 20 Apr 2016 02:54:45 +0000
Message-ID: <14782.c212225693@nixpkgs.nixlore.dev>
In-Reply-To: <14782@nixpkgs.nixlore.dev>
References: <14782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14782#issuecomment-212225693
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like at least a problem with both cups and groff, the cups image is in the $out output, but its searching dev
and the groff/pcre output is in $doc but lacks share/doc/{groff,pcre}/ sub-dir
