From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: disable default go module proxy
Date: Wed, 16 Oct 2019 02:33:03 +0000
Message-ID: <71049.c542483444@nixpkgs.nixlore.dev>
In-Reply-To: <71049@nixpkgs.nixlore.dev>
References: <71049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71049#issuecomment-542483444
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>The modSha256sum has not changed for gcsfuse, jx or pet. Are you sure this is needed?

@c00w is right, modSha256 changed but the old hash is available locally so it doesn't build it.

If you agree with this change, I can update the hash of all the derivations affected.
