From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago: 1.3.5 -> 1.4.2
Date: Wed, 13 May 2020 19:51:55 +0000
Message-ID: <87676.c628210255@nixpkgs.nixlore.dev>
In-Reply-To: <87676@nixpkgs.nixlore.dev>
References: <87676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87676#issuecomment-628210255
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pinned the issue down to a difference between cmake versions.

CMake 3.16.3 works, whereas 3.17.0 does not.
