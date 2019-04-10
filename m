From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.papis: provide as a library too
Date: Wed, 10 Apr 2019 14:08:55 +0000
Message-ID: <59070.r224994012@nixpkgs.nixlore.dev>
In-Reply-To: <59070@nixpkgs.nixlore.dev>
References: <59070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59070#pullrequestreview-224994012
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You need to add each Python dependency as an argument and you should specify `disabled = !isPy3k`.
