From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Warnings about uninitialized variables during GRUB install
Date: Sat, 18 Jul 2015 19:59:48 +0000
Message-ID: <8876.c122589020@nixpkgs.nixlore.dev>
In-Reply-To: <8876@nixpkgs.nixlore.dev>
References: <8876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8876#issuecomment-122589020
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah that section of code is just for change detection so chomp failing is
not a big deal as the empty string will differ in the efisysmountpoint and
force a reinstall.

On Sat, Jul 18, 2015, 04:33 Bjørn Forsman notifications@github.com wrote:

> (It completed successfully though.)
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/8876#issuecomment-122532879.
