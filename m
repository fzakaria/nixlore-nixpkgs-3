From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-option: don't break if `builtins.trace` is used in `<nixos-config>`
Date: Sat, 07 Sep 2019 17:06:14 +0000
Message-ID: <68121.c529126520@nixpkgs.nixlore.dev>
In-Reply-To: <68121@nixpkgs.nixlore.dev>
References: <68121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68121#issuecomment-529126520
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, this PR rewrites nixos-option from sh to C++: https://github.com/NixOS/nixpkgs/pull/68193.
