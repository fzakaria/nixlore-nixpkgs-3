From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: fix breakage on aarch64, where "isArm" is false
Date: Wed, 28 Feb 2018 15:51:00 +0000
Message-ID: <36129.c369283151@nixpkgs.nixlore.dev>
In-Reply-To: <36129@nixpkgs.nixlore.dev>
References: <36129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36129#issuecomment-369283151
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahhhhh. Sorry @dtzWill and @vcunat; I forgot that `isArm` doesn't apply to the entire arm family.
