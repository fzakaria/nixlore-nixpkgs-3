From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: assert whether `name` or (`pname` and `version`) are given
Date: Thu, 03 Jan 2019 22:05:28 +0000
Message-ID: <53327.r189201976@nixpkgs.nixlore.dev>
In-Reply-To: <53327@nixpkgs.nixlore.dev>
References: <53327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53327#pullrequestreview-189201976
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This breaks evaluation of `coqPackages`.
