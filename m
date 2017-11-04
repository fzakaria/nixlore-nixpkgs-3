From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "redmine: mark as broken"
Date: Sat, 04 Nov 2017 11:40:46 +0000
Message-ID: <31211.c341890329@nixpkgs.nixlore.dev>
In-Reply-To: <31211@nixpkgs.nixlore.dev>
References: <31211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31211#issuecomment-341890329
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe replacing `meta.broken` with `meta.knownVulnerabilities` would be a better way now that the second attribute exists.
