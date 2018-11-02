From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: 4.1.3 -> 4.2.1
Date: Fri, 02 Nov 2018 03:30:34 +0000
Message-ID: <49605.c435260475@nixpkgs.nixlore.dev>
In-Reply-To: <49605@nixpkgs.nixlore.dev>
References: <49605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49605#issuecomment-435260475
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case anyone runs into this (somehow), apparently it doesn't build w/clang7 but does using clang5.  Haven't tried clang6.

Error is in commit message: https://github.com/dtzWill/nixpkgs/commit/45c5a94758b69f1080a6929fdb743738e725459f .
