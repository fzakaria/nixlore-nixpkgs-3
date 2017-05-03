From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix buildbot
Date: Wed, 03 May 2017 21:18:24 +0000
Message-ID: <25460.c299038442@nixpkgs.nixlore.dev>
In-Reply-To: <25460@nixpkgs.nixlore.dev>
References: <25460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25460#issuecomment-299038442
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the fixed version, but only for buildbot… As mentionned by @FRidh in 52b1995250c5dd7443c69818d469ef7db0299ffd this update of `os-testr` required for `buildbot` (considering the version of `pbr`) impacts a huge amount of other packages.

I’ll leave the WIP for the moment, I am on it, but it might take time…
