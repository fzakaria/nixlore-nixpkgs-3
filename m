From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: problems with colorful emoji fonts
Date: Mon, 14 Oct 2019 16:03:44 +0000
Message-ID: <53139.c541767237@nixpkgs.nixlore.dev>
In-Reply-To: <53139@nixpkgs.nixlore.dev>
References: <53139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53139#issuecomment-541767237
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

penultimate is disabled by default in 19.09.

Currently I have `fonts.fonts = otherFonts ++ [ joypixels ];` and `fonts.fontconfig.defaultFonts.emoji = ["JoyPixels"];`. But emojis are still not being displayed correctly without re-adding 75-joypixels.conf removed in https://github.com/NixOS/nixpkgs/pull/67663.

Related issue: https://github.com/NixOS/nixpkgs/pull/67667

/cc @jtojnar
