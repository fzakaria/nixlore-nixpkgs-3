From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Confusing appearance of postgresql on brand new system with only httpd running
Date: Thu, 23 Feb 2017 20:10:34 +0000
Message-ID: <23120.c282106582@nixpkgs.nixlore.dev>
In-Reply-To: <23120@nixpkgs.nixlore.dev>
References: <23120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23120#issuecomment-282106582
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I'd think it would better be conditional.  Units should get reloaded on system switch IIRC, before starting new services, so I see no danger in that.
