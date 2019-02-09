From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.requests: update base16 hash to more conventional base32 hash
Date: Sat, 09 Feb 2019 08:38:38 +0000
Message-ID: <55468.c462025924@nixpkgs.nixlore.dev>
In-Reply-To: <55468@nixpkgs.nixlore.dev>
References: <55468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55468#issuecomment-462025924
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We usually prefer base16 for Python packages because these can easily be compared against those published on PyPI.
