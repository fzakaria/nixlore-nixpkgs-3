From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: build using gcc8
Date: Fri, 03 Jan 2020 19:01:20 +0000
Message-ID: <76890.c570665873@nixpkgs.nixlore.dev>
In-Reply-To: <76890@nixpkgs.nixlore.dev>
References: <76890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76890#issuecomment-570665873
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! We didn't catch that one. Though I would prefer to do these overrides only on `i686-linux` if only that arch is indeed affected.
