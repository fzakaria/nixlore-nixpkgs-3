From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: adjust renewal timer options
Date: Sat, 29 Feb 2020 16:46:33 +0000
Message-ID: <80856.c592964637@nixpkgs.nixlore.dev>
In-Reply-To: <80856@nixpkgs.nixlore.dev>
References: <80856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80856#issuecomment-592964637
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> EDIT: has someone addressed the test failure? I thought there was a conversation about that...

Couldn't get it to fail locally; https://github.com/NixOS/nixpkgs/pull/80856/checks?check_run_id=476781247 also passes. https://github.com/NixOS/nixpkgs/pull/80856/checks?check_run_id=476784925 (another attempt) does fail. Looks like a race condition? Don't think that it's introduced by this PR.
