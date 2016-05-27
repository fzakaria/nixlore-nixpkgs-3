From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcdf: added parallel i/o support
Date: Fri, 27 May 2016 18:08:25 +0000
Message-ID: <15721.c222215520@nixpkgs.nixlore.dev>
In-Reply-To: <15721@nixpkgs.nixlore.dev>
References: <15721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15721#issuecomment-222215520
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the travis failure is due to a dependency/dependent being affected by https://github.com/NixOS/nixpkgs/pull/15469
