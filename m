From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] firefox, firefox-bin: 59.0.2 -> 59.0.3, firefox-esr: 2.7.3esr -> 52.7.4esr
Date: Thu, 02 Aug 2018 19:17:07 +0000
Message-ID: <40006.c410037800@nixpkgs.nixlore.dev>
In-Reply-To: <40006@nixpkgs.nixlore.dev>
References: <40006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40006#issuecomment-410037800
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, I brought it back on 18.03.

ATM I'm not even certain it was intentional to remove it on master either, but intuitively if one wants ESR, one probably wants to switch the major version by hand (and thus avoid the default-esr names).
