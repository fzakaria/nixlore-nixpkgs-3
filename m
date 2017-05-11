From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: add setupHook for deterministic build of .pyc in dependents
Date: Thu, 11 May 2017 16:05:49 +0000
Message-ID: <25707.c300837530@nixpkgs.nixlore.dev>
In-Reply-To: <25707@nixpkgs.nixlore.dev>
References: <25707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25707#issuecomment-300837530
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Randomization is only turned off when building packages. Afterwards, this reproducible .pyc is used but the algorithms should then start doing randomization, not already during build-time.
