From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchers: use a meaningful name
Date: Sat, 22 Jun 2019 15:32:22 +0000
Message-ID: <63596.c504675361@nixpkgs.nixlore.dev>
In-Reply-To: <63596@nixpkgs.nixlore.dev>
References: <63596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63596#issuecomment-504675361
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A concrete example of why we don't want to include the repo name: it would cause different store paths for the same commits from the `nixpkgs` and `nixpkgs-channels` repositories.
