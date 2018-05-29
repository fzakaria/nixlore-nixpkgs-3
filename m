From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] pythonPackages.bcc-python: init at 0.5
Date: Tue, 29 May 2018 19:10:53 +0000
Message-ID: <41196.c392905162@nixpkgs.nixlore.dev>
In-Reply-To: <41196@nixpkgs.nixlore.dev>
References: <41196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41196#issuecomment-392905162
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that with `withPackages`/`buildEnv` I intentionally broke support for it. Until 3 years ago we had a lot of Python modules in the top-level package set, and that caused a lot of trouble.
