From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fleet: 4.96.1 -> 5.0.1
Date: Wed, 23 Dec 2026 10:01:40 +0000
Message-ID: <605289.c7988218235@nixpkgs.nixlore.dev>
In-Reply-To: <605289@nixpkgs.nixlore.dev>
References: <605289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605289#issuecomment-7988218235
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223100140.61ywJ8Kc45srH8m-RRohmfYJ45Siel3fYwSqlXMLWQg@z>

Thanks for this.

Before jumping to 5.x what do you think about first bumping to > 4.95 and backport it to 26.11 in a separate PR?

We cannot jump directly to 5.x if we are under on a version older than 4.95. So having the intermediary step (and a release note entry in the PR bumping to 5.x) would be nice.

https://fleetdm.com/releases/fleet-5-0-0#before-you-upgrade
