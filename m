From: "Kruemmelspalter" <Kruemmelspalter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-tuwunel: update config names to align with tuwunel 2.* config
Date: Wed, 23 Dec 2026 15:43:06 +0000
Message-ID: <600487.c7998768509@nixpkgs.nixlore.dev>
In-Reply-To: <600487@nixpkgs.nixlore.dev>
References: <600487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600487#issuecomment-7998768509
X-GitHub-Login: Kruemmelspalter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have pushed a new implementation of the renaming which does everything more clearly and centralized imo
The only downside is that now we can't throw an error if both options are set at the same time, because we can't differentiate between the new option being set by the default or by the module consumer
