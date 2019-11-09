From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Fix/clean up various ibus-engines
Date: Sat, 09 Nov 2019 19:50:26 +0000
Message-ID: <71442.c552131402@nixpkgs.nixlore.dev>
In-Reply-To: <71442@nixpkgs.nixlore.dev>
References: <71442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71442#issuecomment-552131402
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, https://github.com/fujiwarat/ibus-anthy/commit/5a9e4858f1a2b6cad02ef1d272fc5bed959ec0bf is not yet merged to a stable release, so no tests for ibus-anthy.

Managed to get `nixosTests.installed-tests.ibus` down to a single failing test case.
