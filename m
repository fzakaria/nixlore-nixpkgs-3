From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Could an interrupted nixos-rebuild fail to release locks, preventing future rebuilds?
Date: Sun, 16 Jun 2019 07:08:41 +0000
Message-ID: <63183.c502427307@nixpkgs.nixlore.dev>
In-Reply-To: <63183@nixpkgs.nixlore.dev>
References: <63183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63183#issuecomment-502427307
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems `nixos-rebuild` was quit, but the build that was started by the daemon was not. Maybe restarting the daemon is sufficient.
