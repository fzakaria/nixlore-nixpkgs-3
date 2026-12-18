From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] transmission_4: 4.1.4 -> 4.1.5
Date: Fri, 18 Dec 2026 07:21:33 +0000
Message-ID: <599734.r6406324778@nixpkgs.nixlore.dev>
In-Reply-To: <599734@nixpkgs.nixlore.dev>
References: <599734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599734#pullrequestreview-6406324778
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

App starts fine, the test failures do not seem to be new.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599734 --tests`
Commit: `259a04388bda1963da0f0219de08385507abf110`

---
### `aarch64-linux`

  ❌ 2 packages failed to build:

- transmission_4.tests.apparmor (libtransmission_4.tests.apparmor)
- transmission_4.tests.smoke-test (libtransmission_4.tests.smoke-test)

  ✅ 6 packages built:

- fragments
- libtransmission_4
- transmission_4
- transmission_4-gtk
- transmission_4-qt (transmission_4-qt5)
- transmission_4-qt6

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
