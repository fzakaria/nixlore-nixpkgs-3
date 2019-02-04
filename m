From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] NixOS: Run Docker containers as declarative systemd services
Date: Mon, 04 Feb 2019 20:54:41 +0000
Message-ID: <55179.c460409169@nixpkgs.nixlore.dev>
In-Reply-To: <55179@nixpkgs.nixlore.dev>
References: <55179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55179#issuecomment-460409169
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it too complicated for this PR to address mapping ports as well? Would this require `systemd.sockets`? I'm thinking with port mapping this PR would cover 90% of all use cases.

It wouldn't be too hard to handle mapping ports here, as long as we don't try to cover all possible networking setups.  I'll have a go at adding it.
