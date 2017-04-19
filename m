From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unclutter: Fix default value of $DISPLAY
Date: Wed, 19 Apr 2017 16:34:37 +0000
Message-ID: <24601.c295335357@nixpkgs.nixlore.dev>
In-Reply-To: <24601@nixpkgs.nixlore.dev>
References: <24601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24601#issuecomment-295335357
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify, the main problem is using dependencies and ordering in these cases, as they are inherently nonsensical and so require kludges like this. You could for example activate the unit manually in xinitrc, to make use of systemd for supervision & whatnot, I see nothing wrong with that.
