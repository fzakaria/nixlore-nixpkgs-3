From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] fcitx-unikey: init at 0.2.5
Date: Thu, 11 Aug 2016 12:22:55 +0000
Message-ID: <17660.c239145663@nixpkgs.nixlore.dev>
In-Reply-To: <17660@nixpkgs.nixlore.dev>
References: <17660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17660#issuecomment-239145663
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, it seems to work perfectly! (I know nothing about Vietnamese but I can type some funky letters with it :)

I have no problem to be the maintainer as I already maintain a few fcitx related packages and they tend to be quite stable, but feel free to add yourself to `meta.maintainers` if you feel like it. (Being a maintainer just mean you will receive an email when the build fail on Hydra, and get mentioned in issues related to the package)

Also, in case you can write docbook, could you add unikey to the fcitx engines list in the [input methods documentation](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/i18n/input-method/default.xml#L80)?
