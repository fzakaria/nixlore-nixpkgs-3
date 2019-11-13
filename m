From: "tkerber" <tkerber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcash: 1.0.13 -> 2.1.0-1
Date: Wed, 13 Nov 2019 17:40:48 +0000
Message-ID: <73353.c553519373@nixpkgs.nixlore.dev>
In-Reply-To: <73353@nixpkgs.nixlore.dev>
References: <73353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73353#issuecomment-553519373
X-GitHub-Login: tkerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minor delta: I removed the dependency on `libsnark`, which appears to not be needed any longer, and is blocking the aarch64 build.
