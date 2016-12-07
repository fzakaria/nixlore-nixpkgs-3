From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: 3.2.4 -> 3.3.2
Date: Wed, 07 Dec 2016 14:38:02 +0000
Message-ID: <20704.c265463107@nixpkgs.nixlore.dev>
In-Reply-To: <20704@nixpkgs.nixlore.dev>
References: <20704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20704#issuecomment-265463107
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I had to guess, I'd speculate that the tests are failing because we compile with `--without-recommended-packages`.
