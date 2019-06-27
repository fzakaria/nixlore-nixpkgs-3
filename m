From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datadog-agent: fix extraIntegrations
Date: Thu, 27 Jun 2019 18:42:19 +0000
Message-ID: <63864.c506464408@nixpkgs.nixlore.dev>
In-Reply-To: <63864@nixpkgs.nixlore.dev>
References: <63864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63864#issuecomment-506464408
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'll also have to change this doc string: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/monitoring/datadog-agent.nix#L63
And remove those lines: https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/networking/dd-agent/datadog-agent.nix#L29-L30
