From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pantheon.elementary-screenshot-tool: fix conceal text
Date: Mon, 04 Mar 2019 18:54:56 +0000
Message-ID: <56552.c469376669@nixpkgs.nixlore.dev>
In-Reply-To: <56552@nixpkgs.nixlore.dev>
References: <56552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56552#issuecomment-469376669
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The fork might have some extra modifications, though.

Looking at the git history, it's mostly imports https://github.com/elementary/fonts/commit/371c7e926125fb25f301b96acaff66e2905fe460.
Looks like they only care about the `Script` font type.

I'd like to only have one variant of the font in nixpkgs.

> Also using it in screenshot app is probably a security issue – the redacting seems to be reversible with a dictionary christiannaths/Redacted-Font#27

:rofl: Yeah I think Pantheon might be interested in improving the font then.
