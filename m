From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] display/desktop managers: change enable to enums
Date: Sun, 08 May 2016 19:49:48 +0000
Message-ID: <15096.c217742176@nixpkgs.nixlore.dev>
In-Reply-To: <15096@nixpkgs.nixlore.dev>
References: <15096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15096#issuecomment-217742176
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On attribute names, I'd prefer something other than `enable`, since `enable` values are nearly always boolean. I could go with @joachifm's suggestion of `manager`, with `managers` for lists. I would have been okay with `enabled` (interpreted as an adjective, short for `enabledManager`/`enabledManagers`), but it's a little confusing.
