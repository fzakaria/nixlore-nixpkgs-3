From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: setuptools can fetch from PyPI
Date: Tue, 02 May 2017 08:10:58 +0000
Message-ID: <25428.c298545324@nixpkgs.nixlore.dev>
In-Reply-To: <25428@nixpkgs.nixlore.dev>
References: <25428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25428#issuecomment-298545324
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 noticed it in https://github.com/NixOS/nixpkgs/pull/25414. Yes, sandboxing will prevent it, but ideally we wouldn't need sandboxing to prevent it. Let's see whether we can use the distutils.cfg again.
