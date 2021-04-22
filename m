From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: allow custom environment variables to be set
Date: Thu, 22 Apr 2021 14:02:02 +0000
Message-ID: <20822.c824869306@nixpkgs.nixlore.dev>
In-Reply-To: <20822@nixpkgs.nixlore.dev>
References: <20822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20822#issuecomment-824869306
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is useful, since you can do what you want by just doing `overrideAttrs` on the `buildEnv` derivation then adding your `postBuild` and all necessary environment variables there.

I'm in favor of closing this.
