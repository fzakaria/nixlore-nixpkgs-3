From: "jacg" <jacg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webmacs: init at version 0.8
Date: Thu, 19 Sep 2019 13:58:51 +0000
Message-ID: <69088.c533143565@nixpkgs.nixlore.dev>
In-Reply-To: <69088@nixpkgs.nixlore.dev>
References: <69088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69088#issuecomment-533143565
X-GitHub-Login: jacg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm ... I'm not seeing that here (which is exactly the sort of thing that isn't supposed to happen with nix!).

How should I be testing this reliably, locally?

    nix-build $NIXPKGS -A webmacs

certainly doesn't give me the problem you observe.

(Also, when I try to break it deliberately, for example, by changing the revision hash, it happily gives me whatever it built before, which is worrying.)
