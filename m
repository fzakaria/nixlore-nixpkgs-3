From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] salt: Add minion service module
Date: Thu, 11 May 2017 05:53:17 +0000
Message-ID: <25696.c300689689@nixpkgs.nixlore.dev>
In-Reply-To: <25696@nixpkgs.nixlore.dev>
References: <25696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25696#issuecomment-300689689
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Yes, the Salt minion tries to connect to a Salt master on startup, using a default hostname of `salt`. This can be configured as `services.salt.minion.configuration.master`, like any other Salt minion configuration option. See https://docs.saltstack.com/en/latest/ref/configuration/minion.html.
