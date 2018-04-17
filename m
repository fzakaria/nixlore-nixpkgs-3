From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal installer: support cloud-init
Date: Tue, 17 Apr 2018 21:47:06 +0000
Message-ID: <39088.c382159148@nixpkgs.nixlore.dev>
In-Reply-To: <39088@nixpkgs.nixlore.dev>
References: <39088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39088#issuecomment-382159148
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another approach would be to have a minimal script like the one @copumpkin wrote for AWS. Parse at least the ssh stuff and expect a nix expression for the rest. User data is free-form…
