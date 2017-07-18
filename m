From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcsh: Refactor - Remove failing vcsh tests.
Date: Tue, 18 Jul 2017 06:58:42 +0000
Message-ID: <27452.c315975593@nixpkgs.nixlore.dev>
In-Reply-To: <27452@nixpkgs.nixlore.dev>
References: <27452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27452#issuecomment-315975593
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duh, please don't just *disable* tests that fail!

The proper solution was implemented in https://github.com/NixOS/nixpkgs/pull/27446 and has been pushed upstream, so this issue should no longer exist.
