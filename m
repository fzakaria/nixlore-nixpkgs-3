From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sshfsFuse: 2.5 -> 2.7
Date: Sun, 06 Mar 2016 17:33:04 +0000
Message-ID: <13446.c192939787@nixpkgs.nixlore.dev>
In-Reply-To: <13446@nixpkgs.nixlore.dev>
References: <13446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13446#issuecomment-192939787
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `name` and `src.rev` disagree. Maybe factor out a `version` attribute? Also, is there a reason for building from git rather than using a release tarball? Otherwise, this builds & works for me.
