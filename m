From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add nix-store-gcs-proxy service
Date: Wed, 12 Feb 2020 15:28:01 +0000
Message-ID: <79925.r357542602@nixpkgs.nixlore.dev>
In-Reply-To: <79925@nixpkgs.nixlore.dev>
References: <79925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79925#pullrequestreview-357542602
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How and where does this get credentials from? I think we should add a few more lines of documentation either in the options and/or the nixos documentation.

As far as I know it tries to retrieve those credentials from some environment variable and some well known file system location?

Also commented on the test that should probably be improved to do something.
