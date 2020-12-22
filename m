From: "p4block" <p4block@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: console.extraTTYs has no effect
Date: Tue, 22 Dec 2020 18:30:35 +0000
Message-ID: <88085.c749707774@nixpkgs.nixlore.dev>
In-Reply-To: <88085@nixpkgs.nixlore.dev>
References: <88085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88085#issuecomment-749707774
X-GitHub-Login: p4block
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used this option to spawn getty on a serial port so I could control access NixOS from my server's BMC. I can confirm it seems like it stopped working some time ago (it doesn't work now on a 1month old 20.03) and I just _noticed_ because a machine I have on unstable told me that the option was removed. 

Enabling getty@ttyS0 should be enough to get the same result as what the option did in the past, afaik.
