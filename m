From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: add python as a runtime dependency for tracker search
Date: Fri, 12 Apr 2019 07:46:50 +0000
Message-ID: <59293.r225937882@nixpkgs.nixlore.dev>
In-Reply-To: <59293@nixpkgs.nixlore.dev>
References: <59293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59293#pullrequestreview-225937882
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Now the package does not change the upstream code.

Well, now recent `python3` would be included in the closure, because `qbittorent` has by default Search Engines UI (search on trackers) feature.

Reviewed-by: Anton-Latukha <Anton-Latukha@users.noreply.github.com>
