From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetch-cargo-deps: sh -> bash
Date: Thu, 10 Mar 2016 12:23:36 +0000
Message-ID: <10123.c194818065@nixpkgs.nixlore.dev>
In-Reply-To: <10123@nixpkgs.nixlore.dev>
References: <10123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10123#issuecomment-194818065
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm closing this. The proposed change doesn't work in sandboxed environments. Also, I believe this is a more general issue; lots of scripts in nixpkgs use `/bin/sh` and so are unfriendly to non-NixOS distributions.
