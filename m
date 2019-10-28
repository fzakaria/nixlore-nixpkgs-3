From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitlab: 12.3.5 -> 12.4.0 + module fixes
Date: Mon, 28 Oct 2019 17:56:20 +0000
Message-ID: <72088.c547070815@nixpkgs.nixlore.dev>
In-Reply-To: <72088@nixpkgs.nixlore.dev>
References: <72088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72088#issuecomment-547070815
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update breaks the images on the welcome screen - this is apparently a known GitLab issue that is fixed in master, but not yet released. It's nothing disastrous, but looks a bit broken; sounds like they're going to release a patch pretty soon, though, so I'll wait for that before porting this to 19.09.
