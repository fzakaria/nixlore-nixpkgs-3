From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 2.6.7 -> 2.7.0
Date: Thu, 31 Dec 2026 10:52:58 +0000
Message-ID: <609510.c8251922485@nixpkgs.nixlore.dev>
In-Reply-To: <609510@nixpkgs.nixlore.dev>
References: <609510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609510#issuecomment-8251922485
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On Linux the in-app browser and office engines can't be installed in this build because `opencode-desktop` doesn't set the engine trust pins that are compiled in via `option_env!`:

Thanks for your investigation, I really appreciate that, since I never really use `opencode-desktop`. I don't mind at all if you open a separate PR for that.
