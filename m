From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tortoisehg: completely broken
Date: Sat, 02 Dec 2017 11:53:12 +0000
Message-ID: <32245.c348687125@nixpkgs.nixlore.dev>
In-Reply-To: <32245@nixpkgs.nixlore.dev>
References: <32245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32245#issuecomment-348687125
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may have been broken since f0719b5a0b289a011cdcc5c6da3d2fc6ed677917. I have added a test to prevent this in the future: ae2cf0bee8da88e2f4ecf8e227a7ca56f32c0171. Fixed in dccdfca8096c98b09844e99fefaf56ffdde49bf0.
