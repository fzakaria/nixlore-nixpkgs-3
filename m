From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita: crashes when used with wacom stylus
Date: Wed, 23 Jan 2019 01:48:53 +0000
Message-ID: <54470.c456636549@nixpkgs.nixlore.dev>
In-Reply-To: <54470@nixpkgs.nixlore.dev>
References: <54470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54470#issuecomment-456636549
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Have you tried filing this issue upstream https://krita.org/en/get-involved/report-a-bug/ ?

No. Because I did not experience this issue when I last used Krita a few days ago on Arch Linux, I thought it might be a packaging issue.

> I've also noticed some issues in this update #52247.
> Were these present in the current version? @petabyteboy
> 
> ###### This techincially isn't issue hijacking

4.1.7 resolves the problem, so it is indeed an issue that needs to be resolved in nixpkgs.

Also I noticed I made a mistake when I tried to test the stable Krita derivation, now that I actually tested 4.1.1 from stable, it works flawlessly. A bugfix for stable will not be necessary.
