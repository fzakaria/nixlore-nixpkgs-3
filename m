From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: fix errant references when cross-compiling
Date: Tue, 05 Nov 2019 03:04:05 +0000
Message-ID: <65761.r311480585@nixpkgs.nixlore.dev>
In-Reply-To: <65761@nixpkgs.nixlore.dev>
References: <65761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65761#pullrequestreview-311480585
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would put the comments outside the `''...''` that way they don't affect the drv. Otherwise looks good!
