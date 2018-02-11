From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.maintainers: maintainer is now a set
Date: Sun, 11 Feb 2018 13:00:33 +0000
Message-ID: <34842.c364750002@nixpkgs.nixlore.dev>
In-Reply-To: <34842@nixpkgs.nixlore.dev>
References: <34842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34842#issuecomment-364750002
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [ ] Hydra may be affected because the `maintainers` field is now not a list of strings but a list of sets
- [x] I can undo the indentation of the list of maintainers for now to prevent merge conflicts
- [x] fix meta-checking
- [ ] maintainers/scripts/hydra-eval-failures.py
