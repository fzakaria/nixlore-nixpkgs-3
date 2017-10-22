From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pandas: fix evaluation
Date: Sun, 22 Oct 2017 08:56:41 +0000
Message-ID: <30679.c338462028@nixpkgs.nixlore.dev>
In-Reply-To: <30679@nixpkgs.nixlore.dev>
References: <30679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30679#issuecomment-338462028
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We won't just disable the whole test suite. Acceptable solutions are:
- fixing the test suite. Likely upstream has done so.
- disabling the specific tests.
