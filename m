From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to use impureEnvVars
Date: Fri, 01 Sep 2017 10:56:40 +0000
Message-ID: <28816.c326552204@nixpkgs.nixlore.dev>
In-Reply-To: <28816@nixpkgs.nixlore.dev>
References: <28816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28816#issuecomment-326552204
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're using the Nix daemon, then this will not work, since the build will inherit environment variables from the daemon, not from the client.
