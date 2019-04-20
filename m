From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus-table needs gsettings
Date: Sat, 20 Apr 2019 15:49:40 +0000
Message-ID: <56621.c485137552@nixpkgs.nixlore.dev>
In-Reply-To: <56621@nixpkgs.nixlore.dev>
References: <56621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56621#issuecomment-485137552
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How did you install and activate the input method?

    i18n.inputMethod.enabled = "ibus";
    i18n.inputMethod.ibus.engines = with pkgs.ibus-engines; [ table ];

does not seem to be enough.
