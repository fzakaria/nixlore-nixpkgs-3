From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtcreator: 4.6.2 -> 4.9.1
Date: Sat, 01 Jun 2019 22:56:29 +0000
Message-ID: <62307.c497983730@nixpkgs.nixlore.dev>
In-Reply-To: <62307@nixpkgs.nixlore.dev>
References: <62307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62307#issuecomment-497983730
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the `aarch64` build failure: it seems as `botan` isn't used anymore, hence we can remove the patch. I'll push a fix, let's see if `aarch64` continues to build :)
