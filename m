From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.postgresql does not work without local authentication
Date: Tue, 04 Nov 2014 14:36:20 +0000
Message-ID: <1735.c61647891@nixpkgs.nixlore.dev>
In-Reply-To: <1735@nixpkgs.nixlore.dev>
References: <1735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1735#issuecomment-61647891
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manpage says: "When waiting for startup, pg_ctl repeatedly attempts to connect to the server." In other words, it will probably also fail if local connections are not configured correctly.
