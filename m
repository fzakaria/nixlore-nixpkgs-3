From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] foliate: init at 1.5.3
Date: Fri, 26 Jul 2019 04:21:04 +0000
Message-ID: <64536.c515303118@nixpkgs.nixlore.dev>
In-Reply-To: <64536@nixpkgs.nixlore.dev>
References: <64536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64536#issuecomment-515303118
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @worldofpeace, I got those deps from looking at meson files that were checking for them optionally.... but not seeing them now, so maybe goofed on which repo I was looking at or something :3.

Anyway, outstanding issues / unresolved issues AFAIK:

- [ ] package/wrap the python bits that appear to be useful for interacting with Kindle formats?
- [ ] wrap or patch in path for espeak(-ng)
