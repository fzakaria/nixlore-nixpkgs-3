From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-cloud-sdk: 268.0.0 -> 281.0.0
Date: Mon, 24 Feb 2020 00:40:14 +0000
Message-ID: <80923.c590136640@nixpkgs.nixlore.dev>
In-Reply-To: <80923@nixpkgs.nixlore.dev>
References: <80923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80923#issuecomment-590136640
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for contributing! This currently breaks building on macOS, since it's trying to fetch an updated version but expecting the old hash. Can you change the hash to `0hg4823dlnf9ahqh9dr05wsi6cdxn9mbwhg65jng3d2aws3ski6r` on line 24?

I did that and everything seemed to work on my mac.
