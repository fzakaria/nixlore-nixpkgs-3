From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytest: do not store .pytest_cache in $out
Date: Sun, 02 Sep 2018 10:22:13 +0000
Message-ID: <40273.c417919561@nixpkgs.nixlore.dev>
In-Reply-To: <40273@nixpkgs.nixlore.dev>
References: <40273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40273#issuecomment-417919561
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New solution adding a new phase: https://github.com/NixOS/nixpkgs/pull/45898
