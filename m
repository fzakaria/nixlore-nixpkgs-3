From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotifyd: add withMpris and withKeyring optionals
Date: Sun, 19 Apr 2020 12:52:19 +0000
Message-ID: <85471.c616127129@nixpkgs.nixlore.dev>
In-Reply-To: <85471@nixpkgs.nixlore.dev>
References: <85471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85471#issuecomment-616127129
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the merge.

For people wanting to try the mpris feature, note that spotifyd currently doesn't emit anything on dbus yet if the state/current song changes. https://github.com/Spotifyd/spotifyd/issues/457

I'm working on a PR.
