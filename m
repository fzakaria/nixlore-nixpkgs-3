From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trezor: adding glibcLocales to build inputs
Date: Sun, 24 Feb 2019 08:05:10 +0000
Message-ID: <56262.c466743784@nixpkgs.nixlore.dev>
In-Reply-To: <56262@nixpkgs.nixlore.dev>
References: <56262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56262#issuecomment-466743784
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not a `propagatedBuildInputs` but just a `buildInput`. Also, this won't be neccessary anymore since I merged 1fccd255953b6025a4d0342c2cf5641e5b6b6ced in `staging-next`, which will land in `master` in a couple of days. Therefore, I am closing this.
