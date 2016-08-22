From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transcribe: init at 8.40
Date: Mon, 22 Aug 2016 08:59:07 +0000
Message-ID: <17758.c241352928@nixpkgs.nixlore.dev>
In-Reply-To: <17758@nixpkgs.nixlore.dev>
References: <17758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17758#issuecomment-241352928
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RamKromberg, he switched to GTK3 and… the interface is messy, to the point of being unusable. =) At least on my (default?) Adwaita theme.

Also, he switched to GStreamer-1.0, and, after adding all the needed deps, there’s still no audio device available in the app…

I can add a `withGtk3` option that will be switched off by default.

Good idea?
