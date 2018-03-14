From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [RFC] nixpkgs/tests: create nixos-independent PoC tests
Date: Wed, 14 Mar 2018 12:51:16 +0000
Message-ID: <36842.c373009485@nixpkgs.nixlore.dev>
In-Reply-To: <36842@nixpkgs.nixlore.dev>
References: <36842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36842#issuecomment-373009485
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch As you have mentioned the API stability issue (and I do not believe in getting API right the first time, just because having DBus running inside the build is not the thing we have experience with) — would it signal the intention to break things better if I replace `lib/default.nix` with many separate files in `temprorary-helpers/`? This obviously doesn't remove the need to document them.
