From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: Move all wrappings to a single wrapper Nix function
Date: Thu, 28 May 2020 09:53:44 +0000
Message-ID: <88620.c635241010@nixpkgs.nixlore.dev>
In-Reply-To: <88620@nixpkgs.nixlore.dev>
References: <88620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88620#issuecomment-635241010
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be great if symbols like `mpv-with-wrappers` would get a deprecation period instead of breaking downstream immediately.

Since this is a breaking change, this requires an entry in the release notes cc @doronbehar @AndersonTorres
