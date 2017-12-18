From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dolphinEmuMaster: Enable Darwin building
Date: Mon, 18 Dec 2017 23:45:22 +0000
Message-ID: <31546.c352593950@nixpkgs.nixlore.dev>
In-Reply-To: <31546@nixpkgs.nixlore.dev>
References: <31546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31546#issuecomment-352593950
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Rebased onto master
- Bumped to 2017-12-18
- use overrideAttrs instead of overrideDerivation, moving wxGTK31 out of all-packages
