From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2019.10.16 -> 2019.10.22
Date: Sat, 26 Oct 2019 13:08:46 +0000
Message-ID: <71602.r307525464@nixpkgs.nixlore.dev>
In-Reply-To: <71602@nixpkgs.nixlore.dev>
References: <71602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71602#pullrequestreview-307525464
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm not sure what nix-review is doing there but doing `$(nix-build -A youtubeDL)/bin/youtube-dl` does work for me and downloading YouTube videos seems to work.

Reviewed-by: fpletz <fpletz@users.noreply.github.com>
