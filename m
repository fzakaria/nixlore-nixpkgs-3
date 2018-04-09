From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clementine: provide free derivation by default
Date: Mon, 09 Apr 2018 17:22:38 +0000
Message-ID: <38513.c379828588@nixpkgs.nixlore.dev>
In-Reply-To: <38513@nixpkgs.nixlore.dev>
References: <38513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38513#issuecomment-379828588
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A flag is fine as well, as long as the unfree parts are off by default.

> I may be misunderstanding you, but why would you want to solve this with override parameters only?

We can't have top-level attributes for every combination of parameters.
