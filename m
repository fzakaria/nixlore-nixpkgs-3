From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos.users-groups: Set up subuid/subgid mappings for all normal users
Date: Wed, 29 Apr 2020 10:28:34 +0000
Message-ID: <86278.c621116043@nixpkgs.nixlore.dev>
In-Reply-To: <86278@nixpkgs.nixlore.dev>
References: <86278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86278#issuecomment-621116043
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like this change makes it impossible to set this up for non-normal users?

No, that's handled here https://github.com/NixOS/nixpkgs/pull/86278/files#diff-60dbc601a44b1bbbcbf2c21e2e64b7c1R317-R325.
Setting subuids/subgids in a declarative fashion still works the same as before, regardless of `isNormalUser`.
