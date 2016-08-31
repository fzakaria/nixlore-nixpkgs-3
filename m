From: "SN4T14" <SN4T14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packages potentially breaking version parsing
Date: Wed, 31 Aug 2016 18:03:30 +0000
Message-ID: <18162.c243849098@nixpkgs.nixlore.dev>
In-Reply-To: <18162@nixpkgs.nixlore.dev>
References: <18162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18162#issuecomment-243849098
X-GitHub-Login: SN4T14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It'll also break if you don't, the difference is technical debt. 5 years from now, guides can either say "oh by the way, some packages used to have a -git suffix but don't anymore" or "oh yeah if you ever have a git- prefix on your version string, that's stuck there". Either you break a few packages now, or you have a few packages _constantly_ breaking because of this.
