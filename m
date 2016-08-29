From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Merge container configurations correctly.
Date: Mon, 29 Aug 2016 16:11:00 +0000
Message-ID: <17365.c243171427@nixpkgs.nixlore.dev>
In-Reply-To: <17365@nixpkgs.nixlore.dev>
References: <17365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17365#issuecomment-243171427
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I agree with @danbst that we should merge it as-is. I have tried to implement a better solution, and it seems to me that the module system needs patching to support recursive use.
