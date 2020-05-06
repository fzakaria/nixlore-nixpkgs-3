From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shells-environment: Add environment.homeLocalBinInPath
Date: Wed, 06 May 2020 09:36:12 +0000
Message-ID: <87058.r406449450@nixpkgs.nixlore.dev>
In-Reply-To: <87058@nixpkgs.nixlore.dev>
References: <87058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87058#pullrequestreview-406449450
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should add this. If this is really needed you can just put that in your `extraInit`. We just kept the other flag since it had been the default for "forever".
