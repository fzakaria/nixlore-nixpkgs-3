From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ripcord: init at 0.4.23
Date: Fri, 06 Mar 2020 00:12:19 +0000
Message-ID: <80402.c595509195@nixpkgs.nixlore.dev>
In-Reply-To: <80402@nixpkgs.nixlore.dev>
References: <80402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80402#issuecomment-595509195
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Managed to patch the binary so it's using exclusively pure dependencies and no libraries are bundled. Assuming the jump from libsodium.so.18 to libsodium.so.23 doesn't break anything, this is an entirely pure version of the the derivation. If it does break things, at least libsodium will have to be bundled and I'm probably going to pop an anyeurism.
