From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.PDL and dep
Date: Mon, 14 Sep 2020 16:39:29 +0000
Message-ID: <85013.r487954393@nixpkgs.nixlore.dev>
In-Reply-To: <85013@nixpkgs.nixlore.dev>
References: <85013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85013#pullrequestreview-487954393
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This package is not supported on `darwin` since it depends on glibc. Consider setting `platforms = platforms.linux`
