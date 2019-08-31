From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openjdk: enable bootstrapping on ARM
Date: Sat, 31 Aug 2019 14:45:11 +0000
Message-ID: <65247.c526836131@nixpkgs.nixlore.dev>
In-Reply-To: <65247@nixpkgs.nixlore.dev>
References: <65247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65247#issuecomment-526836131
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently for some reason `openjdk11.meta.license` cannot be found (no attribute `license`). Not sure why, but a hotfix would probably be to specify the license in `jfx11` explicitly. I don't currently have time to make a PR, will you take this on @lopsided98?
