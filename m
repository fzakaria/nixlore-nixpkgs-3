From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package update required: Datadog-agent
Date: Thu, 24 May 2018 17:15:55 +0000
Message-ID: <39808.c391792092@nixpkgs.nixlore.dev>
In-Reply-To: <39808@nixpkgs.nixlore.dev>
References: <39808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39808#issuecomment-391792092
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both 5 and 6 should be updated.

There is an unfinished PR for adding v6 in #40399.
Motivation for updating v5 to a newer version is in #40103.

-------

Regarding the update of v5 to a more recent version (latest is `5.24.0`, nixpkgs currently has `5.11.2`) I've been looking at the build a bit. Building a new derivation by just updating the sources produces an output, but the output does not have the default configuration files at the same locations (or at all) as they previously were.
