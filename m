From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Fix pam_kwallet5 integration
Date: Thu, 24 Aug 2017 13:15:11 +0000
Message-ID: <28470.c324631293@nixpkgs.nixlore.dev>
In-Reply-To: <28470@nixpkgs.nixlore.dev>
References: <28470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28470#issuecomment-324631293
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, rest of Nixpkgs follows the convention that binaries are in the first output which libsForQt5 doesn't seem to follow. It probably should.

Is this policy stated anywhere? If Qt-based packages complied with this policy, we could no longer put binaries in their own output. (Qt libraries must go in the first output.)
