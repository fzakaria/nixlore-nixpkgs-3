From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.xserver.libinput: Allow configuration by input type
Date: Fri, 03 Apr 2020 06:53:57 +0000
Message-ID: <75007.c608263373@nixpkgs.nixlore.dev>
In-Reply-To: <75007@nixpkgs.nixlore.dev>
References: <75007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75007#issuecomment-608263373
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would rather see a list or set of libinput configurations, that you can match with any of the xorg matching criteria. I have a device with an unusual builtin "mouse". It isn't classified as a touchpad, but it benefits from special configuration that I don't want applied to an external mouse.
