From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make nixos.stateVersion mandatory
Date: Thu, 01 Aug 2019 13:17:03 +0000
Message-ID: <65314.c517283715@nixpkgs.nixlore.dev>
In-Reply-To: <65314@nixpkgs.nixlore.dev>
References: <65314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65314#issuecomment-517283715
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srhb Yeah, but I'm not sure what would be a good replacement for it. Ideally I'd like to say

> Set it to the NixOS version you initially installed, but only if you recently updated and notice problems. If you're sure that you don't need an older `stateVersion` by checking all things you would have to manually upgrade, you can set it to 19.09

Not sure how this can be phrased better..
