From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pelican-panel: update + pelican-wings: update
Date: Fri, 11 Dec 2026 11:16:40 +0000
Message-ID: <600723.c7618676025@nixpkgs.nixlore.dev>
In-Reply-To: <600723@nixpkgs.nixlore.dev>
References: <600723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600723#issuecomment-7618676025
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211111640.2RotiPAcVg0jHIylTbMotm0mVywn_ACmdA9R7MHK5AU@z>

> > Pelican panel switched to the `php.buildComposerProject2` method.
> 
> Any particular reason for this? But, at first glance, this seems like a good move. I definitely want to test it first though.

1. I found out about it today and it makes the code cleaner
2. It seems like the update scripts can better recognise the `vendorHash` like that
