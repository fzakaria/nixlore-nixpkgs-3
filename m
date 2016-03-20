From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx input method do not work on unstable and 16.03
Date: Sun, 20 Mar 2016 18:05:13 +0000
Message-ID: <14019.c198975288@nixpkgs.nixlore.dev>
In-Reply-To: <14019@nixpkgs.nixlore.dev>
References: <14019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14019#issuecomment-198975288
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe fcitx with gtk plugin was broken by some commit after your pull request #11254 got merged, because at that time fcitx works fine even I set `i18n.defaultLocale = "en_US.UTF-8";`.
