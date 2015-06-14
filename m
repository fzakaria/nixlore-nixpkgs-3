From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findutils: disable test_canonicalize as it fails when user doesn't have permission to list all TMPDIR's parent directories
Date: Sun, 14 Jun 2015 12:59:03 +0000
Message-ID: <8324.c111824745@nixpkgs.nixlore.dev>
In-Reply-To: <8324@nixpkgs.nixlore.dev>
References: <8324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8324#issuecomment-111824745
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman yes, that's exactly why someone would need to put their `TMPDIR` in home. Because actual `/tmp` is mounted `noexec`.
