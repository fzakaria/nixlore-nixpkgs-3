From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird, thunderbird-bin: 45.6.0 -> 45.7.0 [Critical security fix]
Date: Fri, 27 Jan 2017 14:18:59 +0000
Message-ID: <22202.c275675154@nixpkgs.nixlore.dev>
In-Reply-To: <22202@nixpkgs.nixlore.dev>
References: <22202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22202#issuecomment-275675154
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that `updateScript` is introduced to `master` but not to `release-16-09`. Anyway, `sources.nix` is compatible for both branch. So just taking updates from this branch works. I will make a PR.
