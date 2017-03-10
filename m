From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regression: macbook pro 8,2 backlight no longer works right on 17.03
Date: Fri, 10 Mar 2017 13:21:06 +0000
Message-ID: <23594.c285667323@nixpkgs.nixlore.dev>
In-Reply-To: <23594@nixpkgs.nixlore.dev>
References: <23594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23594#issuecomment-285667323
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://wiki.archlinux.org/index.php/backlight#xbacklight -- it seems you need to specify to Xorg what interface to use. Ideally the kernel just won't expose the broken interface; maybe this needs to be filled as a kernel bug?
