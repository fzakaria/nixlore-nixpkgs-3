From: "Sha1rholder" <Sha1rholder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.11] qq: 3.2.34-2026-09-24/7.0.2-2026-09-24 -> 3.2.36-2026-12-16/7.0.6-2026-12-16
Date: Tue, 29 Dec 2026 17:50:52 +0000
Message-ID: <607286.c8194606738@nixpkgs.nixlore.dev>
In-Reply-To: <607286@nixpkgs.nixlore.dev>
References: <607286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607286#issuecomment-8194606738
X-GitHub-Login: Sha1rholder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that #604027 has been merged (`dfe30259f46f33bb3210f9dc4a343cb9d5d721eb`), I have rebased this PR onto the latest `release-26.11` and updated the commit message with `(cherry picked from commit dfe30259f46f33bb3210f9dc4a343cb9d5d721eb)` (adapted from `sources.json` to `sources.nix`).

## `nixpkgs-review` result

Command: `nixpkgs-review rev HEAD -b release-26.11 --no-shell --extra-nixpkgs-config '{ allowUnfree = true; }'`

### `x86_64-linux`

  ✅ 1 package built:

- qq (3.2.34-2026-09-24 -> 3.2.36-2026-12-16)
