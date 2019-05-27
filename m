From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmpi: 4.0.0 -> 4.0.1
Date: Mon, 27 May 2019 07:19:26 +0000
Message-ID: <58757.c496106917@nixpkgs.nixlore.dev>
In-Reply-To: <58757@nixpkgs.nixlore.dev>
References: <58757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58757#issuecomment-496106917
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin should have `CLOCK_MONOTONIC` since d69cc779b520ea74a5b52fa5691f3f8fd7fe9cf3 which updates its Libc package from 1082.50.1 to 1158.50.2 (https://reviews.llvm.org/D27429).
