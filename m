From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vala: cleanup old versions
Date: Wed, 29 Aug 2018 11:15:45 +0000
Message-ID: <45741.c416916412@nixpkgs.nixlore.dev>
In-Reply-To: <45741@nixpkgs.nixlore.dev>
References: <45741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45741#issuecomment-416916412
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good.

I would even remove california, as it has been unmaintained for a long time, but apparently few more apps still depend on 0.34 so we might keep cali for now as well.

Though `libfm` can be bumped to `vala`. I opened an issue for [font-manager](https://github.com/FontManager/master/issues/61) and Midori apparently [just reborned](https://www.midori-browser.org/2018/08/22/in-the-beginning-there-was-a-website/) so they will hopefully fix it soon.
