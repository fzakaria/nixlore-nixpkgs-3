From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/shells: Avoid overriding the environment for other child shells
Date: Thu, 30 Aug 2018 13:32:22 +0000
Message-ID: <45784.c417320520@nixpkgs.nixlore.dev>
In-Reply-To: <45784@nixpkgs.nixlore.dev>
References: <45784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45784#issuecomment-417320520
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What if someone wants to `. /etc/profile` after upgrading?

Everything would stay as it was before this PR as it sets `__ETC_PROFILE_SOURCED=1`.
