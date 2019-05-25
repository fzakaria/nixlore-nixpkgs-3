From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cadvisor: expose interval options
Date: Sat, 25 May 2019 22:28:08 +0000
Message-ID: <62071.c495953169@nixpkgs.nixlore.dev>
In-Reply-To: <62071@nixpkgs.nixlore.dev>
References: <62071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62071#issuecomment-495953169
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are `nullOr str` so that we don't hardcode their defaults in nixpkgs. I would usually choose a nested structure for shorter names, but that didn't fit with the rest of the options.
