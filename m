From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] firefox 70
Date: Tue, 22 Oct 2019 10:16:58 +0000
Message-ID: <71580.c544895025@nixpkgs.nixlore.dev>
In-Reply-To: <71580@nixpkgs.nixlore.dev>
References: <71580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71580#issuecomment-544895025
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> .mil-domains won't be resolved from Russia and Iran

For now, Firefox should only default to Cloudflare in "North America", besides displaying some opt-out dialogue, and the default resolver can prevent this anytime by blocking [a canary domain](https://support.mozilla.org/en-US/kb/canary-domain-use-application-dnsnet).  _At least that's what I remember from discussions in relevant IETF places; I haven't investigated details of the defaults._

I'm certainly not a fan of Mozilla choosing this weird combination of defaults, and we could disable that in nixpkgs somehow (perhaps later).  But in any case, the "war" is primarily about the masses who have no idea about DNS, and I don't think in _our_ case the default applies to that many people.
