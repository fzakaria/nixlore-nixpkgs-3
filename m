From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: 3.0.1 -> 3.13.0
Date: Sat, 14 Mar 2020 18:02:17 +0000
Message-ID: <82602.c599111398@nixpkgs.nixlore.dev>
In-Reply-To: <82602@nixpkgs.nixlore.dev>
References: <82602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82602#issuecomment-599111398
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien do you mind testing this PR? I did the update for you but haven't really tested things out.

On top of calling the generate.sh script, the update process involves forking the cryptpad repo, calling bower2nix, then patching a few of the entries manually because the process isn't very precise. I was hoping that they would move away from bower since it's unmaintained and not very secure.
