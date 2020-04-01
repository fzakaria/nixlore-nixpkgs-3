From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdenlive: set run-time dep paths (fix #83885)
Date: Wed, 01 Apr 2020 07:15:22 +0000
Message-ID: <83932.c607077317@nixpkgs.nixlore.dev>
In-Reply-To: <83932@nixpkgs.nixlore.dev>
References: <83932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83932#issuecomment-607077317
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand the check failure: `Failed during the setup of executing nix-env: Os { code: 2, kind: NotFound, message: "No such file or directory" }`.

And regarding the missing speed effect: I found speed adjustments by right clicking a clip on the timeline.
