From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quasselcore doesn't work because qt5 libs don't have sqlite plugin enabled
Date: Sat, 02 Sep 2017 22:56:29 +0000
Message-ID: <28911.c326773677@nixpkgs.nixlore.dev>
In-Reply-To: <28911@nixpkgs.nixlore.dev>
References: <28911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28911#issuecomment-326773677
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect this might be a special case of "QT_PLUGIN_PATH mechanisms do not work from within systemd services"
