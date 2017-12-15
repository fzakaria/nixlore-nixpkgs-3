From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liquibase-3.5.3 (update) adding PostgreSQL support
Date: Fri, 15 Dec 2017 03:59:32 +0000
Message-ID: <32688.r83711966@nixpkgs.nixlore.dev>
In-Reply-To: <32688@nixpkgs.nixlore.dev>
References: <32688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32688#pullrequestreview-83711966
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Have you tested calling postgres from a liquibase specification?

It should be possible to create an automated test for postgresql, see https://gitlab.techcultivation.org/sangha/sangha-deployment/blob/master/containers/helpers/postgres-template.nix#L31 for an example on how to run postgres inside the build.
If you don’t want to invest the time, a manual test would be enough as well for now.
