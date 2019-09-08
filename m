From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.can: 3.1.0 -> 3.3.1
Date: Sun, 08 Sep 2019 13:20:51 +0000
Message-ID: <68259.c529202097@nixpkgs.nixlore.dev>
In-Reply-To: <68259@nixpkgs.nixlore.dev>
References: <68259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68259#issuecomment-529202097
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I now removed the need to update `hypothesis` by disabling tests for `python-can` under Python 2.7 with hypothesis version 4.7.3. I ran nox-review and everything passed.
