From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome-stable segfaults on image upload
Date: Wed, 13 Feb 2019 14:24:33 +0000
Message-ID: <51870.c463217511@nixpkgs.nixlore.dev>
In-Reply-To: <51870@nixpkgs.nixlore.dev>
References: <51870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51870#issuecomment-463217511
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you're right - I misread your text. I was referring to the chromium version bump on nixpkgs, which doesn't change anything with google-chrome obviously.

I'm currently running google-chrome-stable 72.0.3626.81 (from nixpkgs master) and didn't obsere such crashes.

Can you check if bumping google-chrome-stable to its latest version (72.0.3626.97) fixes it for you?
