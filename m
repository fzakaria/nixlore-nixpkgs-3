From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable grub debug output by default
Date: Sat, 15 Jun 2019 16:03:03 +0000
Message-ID: <62905.c502378389@nixpkgs.nixlore.dev>
In-Reply-To: <62905@nixpkgs.nixlore.dev>
References: <62905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62905#issuecomment-502378389
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My rationale is that it's usually harder to enable boot debug stuff when your system is failing to boot - but if you've explicitly chosen boot eye candy/hiding information over boot output, sure why not I guess. The ideal case would be if the eye candy can fall back to showing the failure information on failure.
