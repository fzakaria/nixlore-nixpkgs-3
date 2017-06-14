From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandas: add 'which' dependency
Date: Wed, 14 Jun 2017 19:30:19 +0000
Message-ID: <26576.c308534304@nixpkgs.nixlore.dev>
In-Reply-To: <26576@nixpkgs.nixlore.dev>
References: <26576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26576#issuecomment-308534304
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because you are in a nix-shell, which pulls `propagatedBuildInputs`. A better fix is to replace `which` in the source with the full path.
