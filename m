From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.can: 3.1.0 -> 3.3.1
Date: Sat, 07 Sep 2019 16:15:35 +0000
Message-ID: <68259.c529122311@nixpkgs.nixlore.dev>
In-Reply-To: <68259@nixpkgs.nixlore.dev>
References: <68259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68259#issuecomment-529122311
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I guess one solution is to disable the failing tests for Python 2 temporarily for these two packages, and add a comment that the disabling can be removed once hypothesis has been upgraded. Would that be a good solution?
