From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntopng: Add patch needed to build with newer libpcap
Date: Thu, 19 Sep 2019 10:03:00 +0000
Message-ID: <69080.r290456120@nixpkgs.nixlore.dev>
In-Reply-To: <69080@nixpkgs.nixlore.dev>
References: <69080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69080#pullrequestreview-290456120
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You need to remove the `broken = true;  # broken since commit "libpcap: 1.8.1 -> 1.9.0"` as well
