From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: openexr build failure blocks nixpkgs-unstable
Date: Fri, 01 May 2020 17:54:07 +0000
Message-ID: <86438.c622492573@nixpkgs.nixlore.dev>
In-Reply-To: <86438@nixpkgs.nixlore.dev>
References: <86438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86438#issuecomment-622492573
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would be fixed by https://github.com/NixOS/nixpkgs/pull/86329, and is also fixed in staging (as we switch to cmake there).
