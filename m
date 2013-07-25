From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: how to customize modules available to ipython?
Date: Thu, 25 Jul 2013 09:39:32 +0000
Message-ID: <64.c21543090@nixpkgs.nixlore.dev>
In-Reply-To: <64@nixpkgs.nixlore.dev>
References: <64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64#issuecomment-21543090
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the main risk with both these approaches is that any python program you use will also see the modules you've installed. I wonder if it's really a problem or not. I can imagine there must be some applications which will break if you don't pin a particular module to a specific version. An imaginary scenario: perhaps wicd requires a particular version of gtk but you install another version into your profile, and then wicd picks that up and fails.
