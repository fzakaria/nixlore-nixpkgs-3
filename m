From: "FPtje" <FPtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: Fix build issue when inside VM and CPU is undetected
Date: Fri, 09 Dec 2016 12:44:22 +0000
Message-ID: <21016.c266005220@nixpkgs.nixlore.dev>
In-Reply-To: <21016@nixpkgs.nixlore.dev>
References: <21016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21016#issuecomment-266005220
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't just set an arbitrary target in the global flags. Note how the target is already set in the local flags below your change.
