From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild switch --upgrade` over ssh may put system into an unusable state
Date: Sat, 03 Feb 2024 16:22:38 +0000
Message-ID: <39118.c1925373746@nixpkgs.nixlore.dev>
In-Reply-To: <39118@nixpkgs.nixlore.dev>
References: <39118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39118#issuecomment-1925373746
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue should not happen anymore since https://github.com/NixOS/nixpkgs/pull/258571 got merged, but I don't think this is available on 23.11.

Will leave this issue open for a while just to make sure that there are no new reports, but eventually we should close this issue.
