From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make polkit optional for a minimal gui system
Date: Wed, 03 Jun 2015 08:44:04 +0000
Message-ID: <8147.c108249513@nixpkgs.nixlore.dev>
In-Reply-To: <8147@nixpkgs.nixlore.dev>
References: <8147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8147#issuecomment-108249513
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm kinda :-1: on this because it just makes it harder to test NixOS (we'd have to check whether certain features work for the polkit and non-polkit case).
