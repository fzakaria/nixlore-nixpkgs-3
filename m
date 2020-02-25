From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inter: 3.11 -> 3.12
Date: Tue, 25 Feb 2020 03:06:57 +0000
Message-ID: <79959.c590659490@nixpkgs.nixlore.dev>
In-Reply-To: <79959@nixpkgs.nixlore.dev>
References: <79959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79959#issuecomment-590659490
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I think the conflict is due to case-sensitivity (or insensitivity on Darwin)-- looks like the conflict is between `Inter-Italic.otf` and the variable font file `inter-italic.otf`.

The hinted files are ttf's so I was too hasty before in suggesting the cause of the problem, sorry :).

Not seeing a clearly best answer, anyone?
Personally I'd prefer to avoid splitting into multiple outputs because that sounds like great way to ensure they aren't used ;).
