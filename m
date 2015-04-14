From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow allowing local access to mysqld socket
Date: Tue, 14 Apr 2015 12:58:00 +0000
Message-ID: <7378.c92812289@nixpkgs.nixlore.dev>
In-Reply-To: <7378@nixpkgs.nixlore.dev>
References: <7378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7378#issuecomment-92812289
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me, though I'm thinking maybe it should be enabled by default? E.g. for Postgres, Unix domain socket access is enabled by default while TCP access is disabled.
