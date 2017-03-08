From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: chown home on createHome
Date: Wed, 08 Mar 2017 15:17:21 +0000
Message-ID: <23623.c285068848@nixpkgs.nixlore.dev>
In-Reply-To: <23623@nixpkgs.nixlore.dev>
References: <23623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23623#issuecomment-285068848
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say changing to `700` is useful . However the docs currently don't describe this so it wouldn't be neccesery to be `docs complete`. If we do add it, we should update the docs.
