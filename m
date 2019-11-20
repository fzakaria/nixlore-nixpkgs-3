From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnash: fix compilation with libgif 5.2
Date: Wed, 20 Nov 2019 13:35:42 +0000
Message-ID: <73040.c556005928@nixpkgs.nixlore.dev>
In-Reply-To: <73040@nixpkgs.nixlore.dev>
References: <73040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73040#issuecomment-556005928
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @timokau I fixed that. At least, I now know what fetchpath does.

Seems to still be the old/wrong hash and fails the checks: https://github.com/NixOS/nixpkgs/pull/73040/checks?check_run_id=311777285
