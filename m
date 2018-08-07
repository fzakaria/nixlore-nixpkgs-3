From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nm-applet: not working in taffybar
Date: Tue, 07 Aug 2018 19:00:31 +0000
Message-ID: <43836.c411165571@nixpkgs.nixlore.dev>
In-Reply-To: <43836@nixpkgs.nixlore.dev>
References: <43836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43836#issuecomment-411165571
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@IvanMalison I've tried adding gnome3.gnome-settings-daemon to `services.udev.packages` as you suggested, and it unfortunately does not fix the problem for me.  Do you have any theories as to why that should work?
