From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] services.redshift: Enable auto-restart
Date: Sun, 29 Dec 2013 17:01:00 +0000
Message-ID: <1425.c31320499@nixpkgs.nixlore.dev>
In-Reply-To: <1425@nixpkgs.nixlore.dev>
References: <1425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1425#issuecomment-31320499
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will also probably help with redshift starting too quickly - before the `display-manager` service has fully started and X is ready.
