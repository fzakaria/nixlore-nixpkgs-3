From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayfire: init at 0.4.0
Date: Sun, 03 May 2020 16:35:36 +0000
Message-ID: <86569.c623138368@nixpkgs.nixlore.dev>
In-Reply-To: <86569@nixpkgs.nixlore.dev>
References: <86569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86569#issuecomment-623138368
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais I'd love to join forces! As I'm not super confident of my skills I'm totally supporting the idea to go on with your PR. Please feel free to look at my PR.
`wf-shell` works, in terms of starting and displaying something. What I did was to point each components metadata directory to $out of the regarding nixpkg, and use a buildEnv of all these paths for the `wcm` utility to pick them up. AFAIK that does work, though I'm not aware of any functionality that `wf-shell` could miss by this attempt.
