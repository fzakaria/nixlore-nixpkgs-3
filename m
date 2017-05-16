From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh: Add Newline to KnownHostsText
Date: Tue, 16 May 2017 09:07:05 +0000
Message-ID: <25818.c301721653@nixpkgs.nixlore.dev>
In-Reply-To: <25818@nixpkgs.nixlore.dev>
References: <25818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25818#issuecomment-301721653
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra has queued >8k jobs on master, even **before** this PR.  It's not Travis that's broken but our workflow of merging larger rebuilds to master directly.
