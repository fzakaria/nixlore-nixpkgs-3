From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/httpd: improve security in configuration file
Date: Thu, 07 Feb 2019 19:49:16 +0000
Message-ID: <55410.c461571081@nixpkgs.nixlore.dev>
In-Reply-To: <55410@nixpkgs.nixlore.dev>
References: <55410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55410#issuecomment-461571081
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Despite claims to the contrary, enabling the `TRACE` method does not expose any security vulnerability in Apache httpd. The `TRACE` method is defined by the HTTP/1.1 specification and implementations are expected to support it.

From https://httpd.apache.org/docs/current/mod/core.html#traceenable
