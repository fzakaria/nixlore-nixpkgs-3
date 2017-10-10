From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Rust] How to package crate without Cargo.lock
Date: Tue, 10 Oct 2017 10:46:52 +0000
Message-ID: <29981.c335434272@nixpkgs.nixlore.dev>
In-Reply-To: <29981@nixpkgs.nixlore.dev>
References: <29981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29981#issuecomment-335434272
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See for an example https://github.com/NixOS/nixpkgs/pull/30088/commits/c3d5fd511c8c049bf61e49f2794a10c5369e2c49 you probably want  `cargoUpdateHook` instead.

On the long run we should fix the patch phase instead.
