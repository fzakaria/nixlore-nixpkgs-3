From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard module issue / upgrade 18.09 -> 19.03
Date: Sat, 13 Apr 2019 20:07:13 +0000
Message-ID: <56040.c482876566@nixpkgs.nixlore.dev>
In-Reply-To: <56040@nixpkgs.nixlore.dev>
References: <56040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56040#issuecomment-482876566
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, this is starting to look like it is not related to the NixOS upgrade: our `booted-system` genuinely did not have wireguard enabled. That’s confusing, and I don’t understand how it worked before, but now I believe, all we really need is a reboot.
