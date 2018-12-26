From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetype: 2.9 -> 2.9.1
Date: Wed, 26 Dec 2018 21:30:13 +0000
Message-ID: <52524.c450029046@nixpkgs.nixlore.dev>
In-Reply-To: <52524@nixpkgs.nixlore.dev>
References: <52524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52524#issuecomment-450029046
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stephengroat what locale do you have configured? Something like `export LC_ALL=en_US.utf-8` should fix the `nox-review` failure.
