From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify broken by libgcrypt upgrade
Date: Wed, 03 Jun 2015 14:27:37 +0000
Message-ID: <8156.c108453540@nixpkgs.nixlore.dev>
In-Reply-To: <8156@nixpkgs.nixlore.dev>
References: <8156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8156#issuecomment-108453540
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@monocell if anything depends on an older version of a lib it's ok to readd it. Feel free to make a PR to reintroduce the older version and let spotify use it. cc @wkennington
