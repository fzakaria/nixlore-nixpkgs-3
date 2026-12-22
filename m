From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] obs-studio: clean up and modernise
Date: Tue, 22 Dec 2026 08:23:58 +0000
Message-ID: <603079.c7943154090@nixpkgs.nixlore.dev>
In-Reply-To: <603079@nixpkgs.nixlore.dev>
References: <603079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603079#issuecomment-7943154090
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All good! OBS has some pretty non-obvious quirks going on, but I'm sure we'll get used to it, the team is only a week old after all.

Going forward, it's probably best to avoid bundling big changes in batches so we can spot things like this more easily, and to check the documentation before removing flags.
