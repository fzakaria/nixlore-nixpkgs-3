From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add optional manylinux1 (PEP 513) support for Python
Date: Sun, 12 May 2019 18:14:28 +0000
Message-ID: <55812.c491617028@nixpkgs.nixlore.dev>
In-Reply-To: <55812@nixpkgs.nixlore.dev>
References: <55812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55812#issuecomment-491617028
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, nothing needs to be added to `buildEnv `or `buildPythonPackage`. If you take my branch, and add the `autopatchelfhook` there as `setupHook`, then it should work fine.
