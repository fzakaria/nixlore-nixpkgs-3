From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 53 -> 54
Date: Sat, 15 Oct 2016 13:43:37 +0000
Message-ID: <19565.c253985048@nixpkgs.nixlore.dev>
In-Reply-To: <19565@nixpkgs.nixlore.dev>
References: <19565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19565#issuecomment-253985048
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I need help with this... :D

I don't even see your error when I build `chromiumDev`. It complains a lot about PepperFlash and I have spent a good amount of time on this and got nowhere...

I get these

`/opt/google/chrome-unstable/PepperFlash: Not found in archive`
`chmod: cannot access 'PepperFlash/libpepflashplayer.so': No such file or directory`
`unable to read file PepperFlash/manifest.json: No such file or directory`

Seemed to me that PepperFlash has been removed but I am not sure how I would go about fixing that. I don't think I understand the nix expressions for Chromium...
