From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pavucontrol: no controls (no desktop-xmonad)
Date: Sat, 03 Dec 2016 11:10:08 +0000
Message-ID: <20829.c264632795@nixpkgs.nixlore.dev>
In-Reply-To: <20829@nixpkgs.nixlore.dev>
References: <20829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20829#issuecomment-264632795
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you post a bit more info, such as what is the GTK theme you are using?

A way to possibly solve this, albeit crude, would be to reset the respective settings, e.g. deleting your `~/.config/gtk-3.0` directory.
