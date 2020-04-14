From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/httpd: modernize module standards
Date: Tue, 14 Apr 2020 00:14:32 +0000
Message-ID: <85043.c613158099@nixpkgs.nixlore.dev>
In-Reply-To: <85043@nixpkgs.nixlore.dev>
References: <85043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85043#issuecomment-613158099
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin thank you for the config. I put together a configuration that uses a self signed certificate instead of `enableACME` and I'm unable to reproduce the error you have. Is there any more details you can provide, or maybe a nixos container to reproduce this?
