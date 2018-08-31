From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Hangups 0.4.5
Date: Fri, 31 Aug 2018 13:10:05 +0000
Message-ID: <44425.c417659003@nixpkgs.nixlore.dev>
In-Reply-To: <44425@nixpkgs.nixlore.dev>
References: <44425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44425#issuecomment-417659003
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hangups seems to also be used as a library, e.g. by Home Assistant. So, it should be added to `pythonPackages`. What do you think?
This would mean we cannot override package versions, however we can probably just replace `==` by `>=` in `postPatch`.
