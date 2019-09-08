From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-cbindgen: 0.8.7 -> 0.9.0
Date: Sun, 08 Sep 2019 17:43:41 +0000
Message-ID: <65856.c529225483@nixpkgs.nixlore.dev>
In-Reply-To: <65856@nixpkgs.nixlore.dev>
References: <65856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65856#issuecomment-529225483
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizeman that is probably due to some cargo-vendor changes yet again.. It has a habit to change hashes between releases. Can you tell me which nixpkgs revision you are on?

In the long run we should fix that up...
