From: "Balletie" <Balletie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-fonts: Fix output hash
Date: Thu, 01 Sep 2016 13:22:12 +0000
Message-ID: <18092.c244076628@nixpkgs.nixlore.dev>
In-Reply-To: <18092@nixpkgs.nixlore.dev>
References: <18092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18092#issuecomment-244076628
X-GitHub-Login: Balletie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin I am still getting the same error:

`output path ‘/nix/store/n39mbp5nbw8vmrsnhgc2m7sk1p152qn9-google-fonts’ has r:sha256 hash ‘13l78kdn5px2n5jkbdmligmmgij7dlfkvahgy6wmg3515496cj7k’ when ‘0q03gg0sh2mljlbmhamnxz28d13znh9dzca84p554s7pwg6z4wca’ was expected
`

I don't know why it's different than when building on Travis...
