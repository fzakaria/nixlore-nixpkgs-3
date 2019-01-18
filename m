From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use ${stdenv.shell} instead of /bin/sh where possible
Date: Fri, 18 Jan 2019 11:42:57 +0000
Message-ID: <54094.c455519247@nixpkgs.nixlore.dev>
In-Reply-To: <54094@nixpkgs.nixlore.dev>
References: <54094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54094#issuecomment-455519247
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see this also injects `stdenv.shell` into runtime scripts; does that Just Work when cross-compiling?
