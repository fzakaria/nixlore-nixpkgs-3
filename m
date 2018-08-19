From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linbox: Add darwin support
Date: Sun, 19 Aug 2018 15:44:25 +0000
Message-ID: <45015.c414136231@nixpkgs.nixlore.dev>
In-Reply-To: <45015@nixpkgs.nixlore.dev>
References: <45015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45015#issuecomment-414136231
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, interesting. Maybe its just because of the indirect mixing of the two blas versions, maybe because the blas issue is more widespread and not an fflas_ffpack issue after all.

Okay, excited to see sage build on darwin :) When you fix the platform list this should be ready for merge.
