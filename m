From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP Python: use NIX_PYTHONPATH everywhere instead of PYTHONPATH
Date: Mon, 14 Oct 2019 14:44:01 +0000
Message-ID: <71118.c541721304@nixpkgs.nixlore.dev>
In-Reply-To: <71118@nixpkgs.nixlore.dev>
References: <71118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71118#issuecomment-541721304
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can `export NIX_PYTHONPATH` without breaking support for `PYTHONPATH`.
