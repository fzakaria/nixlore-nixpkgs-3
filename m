From: "FireyFly" <FireyFly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] j: add avxSupport option
Date: Wed, 13 May 2020 22:53:33 +0000
Message-ID: <87546.c628287135@nixpkgs.nixlore.dev>
In-Reply-To: <87546@nixpkgs.nixlore.dev>
References: <87546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87546#issuecomment-628287135
X-GitHub-Login: FireyFly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh interesting! Updated the PR to default to `false` instead, since it seems we all feel that makes more sense as a default. It could always be changed later down the line once AVX support is more widespread.
