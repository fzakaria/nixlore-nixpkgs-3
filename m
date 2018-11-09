From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yacreader: init at 9.5.0, libunarr: init at 1.0.1
Date: Fri, 09 Nov 2018 12:20:22 +0000
Message-ID: <49737.r173386016@nixpkgs.nixlore.dev>
In-Reply-To: <49737@nixpkgs.nixlore.dev>
References: <49737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49737#pullrequestreview-173386016
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please add `enableParallelBuilding = true;` to both packages

It builds fine on nixos-18.09 otherwise
