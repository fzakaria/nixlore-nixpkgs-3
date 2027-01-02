From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.spook: disable tests checking for exact version numbers
Date: Sat, 02 Jan 2027 03:29:10 +0000
Message-ID: <610403.c8297840220@nixpkgs.nixlore.dev>
In-Reply-To: <610403@nixpkgs.nixlore.dev>
References: <610403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610403#issuecomment-8297840220
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I routinely run into breakages when my zwave-js-server version doesn't match hass's version (and have made my own VM test as a pre-switch condition as a result), so these version mismatches sometimes have consequences.

Any way we could test this in Nixpkgs on top of `tests.home-assistant-components.zwave_js` so a update like https://github.com/NixOS/nixpkgs/pull/604006 isn't merged?
