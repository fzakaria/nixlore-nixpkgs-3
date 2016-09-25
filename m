From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug Fix Bonanza: Triage Vulnerabilities Since 16.03 (Vulnerability Roundup 1)
Date: Sun, 25 Sep 2016 11:53:27 +0000
Message-ID: <18856.c249417451@nixpkgs.nixlore.dev>
In-Reply-To: <18856@nixpkgs.nixlore.dev>
References: <18856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18856#issuecomment-249417451
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~pigz 2.3.1 was vulnerable. 2.3.3, which is in stable, is not affected anymore, because this [patch](https://github.com/madler/pigz/commit/fdad1406b3ec809f4954ff7cdf9e99eb18c2458f) was applied.~~ (Ticked by @grahamc, thank you!)
