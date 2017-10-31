From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugin: 2016.2.0 -> 2017.0.0
Date: Tue, 31 Oct 2017 02:52:53 +0000
Message-ID: <31018.c340644892@nixpkgs.nixlore.dev>
In-Reply-To: <31018@nixpkgs.nixlore.dev>
References: <31018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31018#issuecomment-340644892
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We prefer to select alternative versions in `all-packages` because it makes it easier to see what packages depend on alternative versions, and to switch the default version later. See e.g. https://github.com/NixOS/nixpkgs/blob/33c0dcacd0d61a41e6fdfb3244dd1fd442cf0738/pkgs/top-level/all-packages.nix#L11019
