From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: v243.3 -> v243.4
Date: Wed, 27 Nov 2019 23:57:59 +0000
Message-ID: <74207.c559289906@nixpkgs.nixlore.dev>
In-Reply-To: <74207@nixpkgs.nixlore.dev>
References: <74207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74207#issuecomment-559289906
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Only if time.timeZone is set! Otherwise timezones can still be set using `timedatectl set-timezone`— I use this since I don't consider my laptop's current physical location as part of its config.

I'm not sure if this is properly supported at all.

Does this mean this PR should be done differently?
