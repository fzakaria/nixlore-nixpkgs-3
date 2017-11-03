From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: pymysql 0.6.6 -> 0.7.11
Date: Fri, 03 Nov 2017 06:39:56 +0000
Message-ID: <30858.c341631135@nixpkgs.nixlore.dev>
In-Reply-To: <30858@nixpkgs.nixlore.dev>
References: <30858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30858#issuecomment-341631135
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej any suggestion on how to do this automatically?

Reasons for moving:
1. reduce size of `python-packages.nix`
2. reduces merge issues
3. easier to track history
4. individual expressions can more easily be manipulated externally. E.g., I wrote `maintainers/scripts/update-python-libraries`.
