From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethrun: init at 0.1.0
Date: Wed, 19 Apr 2017 15:45:03 +0000
Message-ID: <24819.c295316761@nixpkgs.nixlore.dev>
In-Reply-To: <24819@nixpkgs.nixlore.dev>
References: <24819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24819#issuecomment-295316761
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got `output path ‘/nix/store/f4cfq4cfig3j2i04rvqd3dirzfkq6451-ethrun-0.1.0-fetch’ has r:sha256 hash ‘0grf3gyxwcwrx06bmdx29ipnv332wiihbvpz774gwba6jbvhr5is’ when ‘14x8pbjgkz0g724lnvd9mi2alqd6fipjljw6xsraf9gqwijn1knq’ was expected` when I tried to build this. Can you update the `depsSha256` to `0grf3gyxwcwrx06bmdx29ipnv332wiihbvpz774gwba6jbvhr5is` and see if it still builds for you?
