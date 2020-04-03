From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp: 20191119 -> 20200225.1
Date: Fri, 03 Apr 2020 02:16:58 +0000
Message-ID: <84149.r386895962@nixpkgs.nixlore.dev>
In-Reply-To: <84149@nixpkgs.nixlore.dev>
References: <84149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84149#pullrequestreview-386895962
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`or-tools` is the whole reason I added `abseil-cpp` to Nixpkgs, and is still its only consumer. If `or-tools` doesn’t build, we’ll need to come up with a different strategy.
