From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.weasyprint: init at 45
Date: Sat, 13 Apr 2019 19:46:09 +0000
Message-ID: <57377.c482873429@nixpkgs.nixlore.dev>
In-Reply-To: <57377@nixpkgs.nixlore.dev>
References: <57377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57377#issuecomment-482873429
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> for me now on master, the `python3.7-CairoSVG-2.3.0` dependency fails its `isort-check` test

fixed in bc14eedcb1766b91ca29ba6adbd62dca2102d17c

@elohmeier Once you rebase your branch on master, you'll see that weasyprint fails to build with `pytest: command not found` due to https://github.com/NixOS/nixpkgs/pull/57377#discussion_r264424912.
