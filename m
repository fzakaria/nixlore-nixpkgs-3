From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Black Screen on SDDM start since Plasma 5.12
Date: Fri, 16 Feb 2018 09:02:19 +0000
Message-ID: <35013.c366179124@nixpkgs.nixlore.dev>
In-Reply-To: <35013@nixpkgs.nixlore.dev>
References: <35013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35013#issuecomment-366179124
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please delete the sddm qml cache dir?
`sudo rm -fr /var/lib/sddm/.cache/sddm-greeter/qmlcache`

If that fixes it, this belongs to:
https://github.com/NixOS/nixpkgs/issues/32577
