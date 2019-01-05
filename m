From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Language packs for pkgs.firefoxWrapper
Date: Sat, 05 Jan 2019 23:21:10 +0000
Message-ID: <3541.c451700754@nixpkgs.nixlore.dev>
In-Reply-To: <3541@nixpkgs.nixlore.dev>
References: <3541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3541#issuecomment-451700754
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the language pack setting is not respected, the language is always en_US, even if localectl says otherwise.

Make sure `intl.locale.requested` in `about:config` is empty.

https://mail.mozilla.org/pipermail/firefox-dev/2017-December/005991.html
