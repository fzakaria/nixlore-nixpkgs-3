From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: problems with colorful emoji fonts
Date: Mon, 14 Oct 2019 17:39:25 +0000
Message-ID: <53139.c541816656@nixpkgs.nixlore.dev>
In-Reply-To: <53139@nixpkgs.nixlore.dev>
References: <53139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53139#issuecomment-541816656
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good.

I am not familiar with Qt text rendering stack. Perhaps it does not support `emoji` generic font family?

Maybe pretending the font also matches other generic font families [like Arch does](https://git.archlinux.org/svntogit/community.git/tree/trunk/75-joypixels.conf?h=packages/ttf-joypixels&id=b2b38f8393ec56ed7338c256f5b85f3439a2dfc3#n30) is what made it work for you but that is not really something suitable for inclusion due to the potential conflict outlined in the file.
