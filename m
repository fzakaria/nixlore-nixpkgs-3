From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustc: 1.21.0 -> 1.22.1
Date: Wed, 27 Dec 2017 14:15:15 +0000
Message-ID: <31982.c354119816@nixpkgs.nixlore.dev>
In-Reply-To: <31982@nixpkgs.nixlore.dev>
References: <31982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31982#issuecomment-354119816
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 are you going to look into it? The other platforms is just a timeout because rust takes a long time to compile.

The last change I pushed allows for git dependencies in the Cargo.lock, but it will mean updating all the cargoSha256 again. I will do it but I want to get rust sorted out first.
