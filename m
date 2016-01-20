From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sopel: 6.1.1 -> 6.2.1
Date: Wed, 20 Jan 2016 09:36:25 +0000
Message-ID: <12485.c173145308@nixpkgs.nixlore.dev>
In-Reply-To: <12485@nixpkgs.nixlore.dev>
References: <12485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12485#issuecomment-173145308
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unfortunately just adding the test runner as input is not sufficient. We also need to actually run it. In `python-packages.nix` you can see some examples how pytest is invoked.
