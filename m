From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-c: 0.15.0 -> 0.18.2
Date: Mon, 27 Jul 2026 18:30:52 +0000
Message-ID: <529757.c5095249924@nixpkgs.nixlore.dev>
In-Reply-To: <529757@nixpkgs.nixlore.dev>
References: <529757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529757#issuecomment-5095249924
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260727183052.z7zbjVFUwfGfPVUcBWBpiXO7yAAl2VyyUIWUMDKW8Us@z>

This PR handles the following security issues:

| GHSA                | CVE            | Fixed in |
|---------------------|----------------|----------|
| GHSA-jh48-qjf5-fx5v | CVE-2026-44236 | 0.16.0   |
| GHSA-9mmv-r8g3-qp46 | CVE-2026-44235 | 0.16.0   |
| GHSA-jgjf-7fwf-f3c7 | CVE-2026-59986 | 0.17.0   |
| GHSA-hfjv-vcp3-39wh | CVE-2026-61547 | 0.17.0   |

Notably, none of the related CVEs have been published, while the project advisories have been.
