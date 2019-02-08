From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/php: init new php module for command line usage
Date: Fri, 08 Feb 2019 22:14:06 +0000
Message-ID: <55460.c461965185@nixpkgs.nixlore.dev>
In-Reply-To: <55460@nixpkgs.nixlore.dev>
References: <55460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55460#issuecomment-461965185
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc my concern with that approach was that maybe httpd and phpfpm would read that configuration as well which would obviously have problems if you're mixing and matching php versions between httpd, phpfpm, and command line php.

I'll check if this if the case or not and report back.
