From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] RFC #33
Date: Tue, 11 Sep 2018 20:00:13 +0000
Message-ID: <46530.c420404890@nixpkgs.nixlore.dev>
In-Reply-To: <46530@nixpkgs.nixlore.dev>
References: <46530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46530#issuecomment-420404890
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tangential: I’d leave the stuff in `debug.nix` and make `debug.nix` depend on `logging.nix`. Debug statements should usually not stay in the code once it’s commited.
