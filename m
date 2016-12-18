From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GHC pax fixes
Date: Sun, 18 Dec 2016 13:53:02 +0000
Message-ID: <21163.c267822348@nixpkgs.nixlore.dev>
In-Reply-To: <21163@nixpkgs.nixlore.dev>
References: <21163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21163#issuecomment-267822348
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti great, thank you! `paxctl` is generally safe in my experience, but it can conflict with `patchelf` when dealing with pre-compiled binaries (per what I've personally seen, fwiw).
