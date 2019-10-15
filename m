From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP Python: use NIX_PYTHONPATH everywhere instead of PYTHONPATH
Date: Tue, 15 Oct 2019 13:01:53 +0000
Message-ID: <71118.c542199728@nixpkgs.nixlore.dev>
In-Reply-To: <71118@nixpkgs.nixlore.dev>
References: <71118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71118#issuecomment-542199728
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, `NIX_PYTHONPATH` gets unset immediately, so it would not break https://github.com/NixOS/nixpkgs/issues/71110.
