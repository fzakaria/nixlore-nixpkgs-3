From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pika: 1.3.2 -> 1.5.1
Date: Mon, 14 Dec 2026 06:19:50 +0000
Message-ID: <597203.r6325578347@nixpkgs.nixlore.dev>
In-Reply-To: <597203@nixpkgs.nixlore.dev>
References: <597203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597203#pullrequestreview-6325578347
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks fine, the build failures I observed seems to come from a flaky tests in dramatiq `tests/middleware/test_asyncio.py::test_event_loop_thread_run_coroutine_interrupted`, not the upgrade.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 597203`
Commit: `43ab541180721c47e35a714b18929e7466cc67f2`

---
### `aarch64-linux`

  ❌ 8 packages failed to build:

- authentik
- canaille
- fittrackee
- python314Packages.dramatiq
- python314Packages.dramatiq-abort
- python314Packages.dramatiq-eager-broker
- python314Packages.flask-dramatiq
- python314Packages.periodiq

  ✅ 30 packages built:

- calendar-cli
- clockenstein
- errands
- etesync-dav
- gtg
- open-web-calendar
- plann
- python313Packages.caldav
- python313Packages.dramatiq
- python313Packages.dramatiq-abort
- python313Packages.dramatiq-eager-broker
- python313Packages.fedora-messaging
- python313Packages.flask-dramatiq
- python313Packages.periodiq
- python313Packages.pika
- python313Packages.pika-pool
- python313Packages.radicale-infcloud
- python313Packages.swh-scheduler
- python313Packages.weblate-schemas
- python314Packages.caldav
- python314Packages.fedora-messaging
- python314Packages.pika
- python314Packages.pika-pool
- python314Packages.radicale-infcloud
- python314Packages.swh-scheduler
- python314Packages.weblate-schemas
- radicale
- swh
- tests.home-assistant-components.caldav
- weblate

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
