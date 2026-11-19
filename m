From: "trbn1" <trbn1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] bulwark: 1.14.2 -> 1.22.1, nixos/bulwark: remove default policies and refer to upstream; update upstream config references, bulwark-plugins: add missing plugins from extension store, bulwark-plugins: update
Date: Thu, 19 Nov 2026 11:18:02 +0000
Message-ID: <574920.c7007568307@nixpkgs.nixlore.dev>
In-Reply-To: <574920@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920#issuecomment-7007568307
X-GitHub-Login: trbn1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261119111802.TVQvjZUKmqAc89DB_hkvrNv3ce2Z8KjRxE6hPMYkfYc@z>

FYI: this PR is required for anyone trying to migrate from `stalwart_0_16` to `stalwart_1_0`, per upstream docs https://bulwarkmail.org/docs/deployment/updating/stalwart-1-0

> Upgrade Bulwark, and Bulwark Lite, to 1.18.0 or newer before you switch the mail server. Older releases don't work with Stalwart 1.0: sign-in with a two-factor code fails, Lite can't be installed as a Stalwart Application, the calendar stays empty, creating an event reports a failure after the server saved it, contacts lose their photos when they are saved, and sending stops after about 500 messages per account. Release 1.18.0 works with Stalwart 0.16.6 and newer as well, so it can go first. [Updating](https://bulwarkmail.org/docs/deployment/updating) has the steps for each install type.
