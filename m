From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptsetup: 2.0.3 -> 2.0.4
Date: Thu, 06 Sep 2018 12:59:03 +0000
Message-ID: <45385.c419083656@nixpkgs.nixlore.dev>
In-Reply-To: <45385@nixpkgs.nixlore.dev>
References: <45385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45385#issuecomment-419083656
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version fails tests. Revert PR: #46151.

(Yet another issue found via `doCheckByDefault`.)
