From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openttd-jgrpp: 0.73.5 -> 0.74.0
Date: Fri, 18 Dec 2026 00:28:48 +0000
Message-ID: <602316.c7825766112@nixpkgs.nixlore.dev>
In-Reply-To: <602316@nixpkgs.nixlore.dev>
References: <602316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602316#issuecomment-7825766112
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am wondering why this update wasn't done by [r-ryantm](https://github.com/r-ryantm) 🤔 (I mean the update automation/update scripts)

`# openttd's CMake 4.5 fix is already in this source`

this is the cause :D the bot tried it once but patch failed to apply, see link in PR description.
