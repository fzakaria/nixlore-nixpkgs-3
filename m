From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-oss: init at 1.44.2
Date: Sat, 20 Jun 2020 09:14:49 +0000
Message-ID: <86122.c646967095@nixpkgs.nixlore.dev>
In-Reply-To: <86122@nixpkgs.nixlore.dev>
References: <86122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86122#issuecomment-646967095
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am still unsure why aarch64 yarn cache sha256 is different on @GrahamcOfBorg, since i run many times on packet host aarch64 instance and got same hash. `yarn install` is non deterministic between different platforms, and i don't know how to force it to be more deterministic, or just to force it to download everything.

You can check with diffoscope between archives from different architectures.
