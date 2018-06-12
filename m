From: "yrashk" <yrashk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sit: 0.3.2 -> 0.4.0
Date: Tue, 12 Jun 2018 17:47:03 +0000
Message-ID: <41863.c396676005@nixpkgs.nixlore.dev>
In-Reply-To: <41863@nixpkgs.nixlore.dev>
References: <41863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41863#issuecomment-396676005
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a known sporadic error in tests associated with invoking gpg -- at times it seems to not be able to connect to its gpg-agent. I've spent many hours on this but so far found no solution.
