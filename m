From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wt3: 3.3.11 -> 3.4.0, wt4: 4.0.5 -> 4.1.0
Date: Sun, 04 Aug 2019 22:19:13 +0000
Message-ID: <65944.c518040819@nixpkgs.nixlore.dev>
In-Reply-To: <65944@nixpkgs.nixlore.dev>
References: <65944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65944#issuecomment-518040819
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ../src/include/../common/classes/fb_atomic.h:521:2: error: #error AtomicCounter: implement appropriate code for your platform!

(see the aarch-64 build at https://logs.nix.ci/?key=nixos/nixpkgs.65944&attempt_id=771fda62-66c0-48ae-8a28-f9dfafe2a48f)

Unless there's somewhere a pending, unreleased fix, I'd exclude aarch64 for now, right?
