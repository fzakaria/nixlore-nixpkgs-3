From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npm2nix: 6.0.0
Date: Thu, 05 May 2016 19:04:34 +0000
Message-ID: <15045.c217245206@nixpkgs.nixlore.dev>
In-Reply-To: <15045@nixpkgs.nixlore.dev>
References: <15045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15045#issuecomment-217245206
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`npm install` is trying to access the network so it won't work with the sandboxed builds. not sure why nox-review hasn't caught that.
