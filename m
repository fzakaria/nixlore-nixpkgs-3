From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bs-platform: 6.2.1 -> 7.0.1
Date: Sat, 11 Jan 2020 20:47:59 +0000
Message-ID: <76104.r341540569@nixpkgs.nixlore.dev>
In-Reply-To: <76104@nixpkgs.nixlore.dev>
References: <76104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76104#pullrequestreview-341540569
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please add
```
  badPlatforms = lib.platforms.aarch;
```
to prevent hydra trying to build this all the time :)
