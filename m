From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Okular's PDF rendering is awful
Date: Thu, 03 Sep 2015 06:09:01 +0000
Message-ID: <6366.c137346066@nixpkgs.nixlore.dev>
In-Reply-To: <6366@nixpkgs.nixlore.dev>
References: <6366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6366#issuecomment-137346066
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(just asides) Actually, hinting makes subpixel rendering slightly less relevant, as it distorts the shapes a little to better align with the pixel matrix. Many old fonts without good hinting information are set (in /etc/fonts) to use fontconfig's auto-hinter &ndash; that's per font setting, depending on which variant "looks better".
