From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] BundlerEnv, now with groups and paths
Date: Mon, 03 Jul 2017 00:58:42 +0000
Message-ID: <25980.c312527957@nixpkgs.nixlore.dev>
In-Reply-To: <25980@nixpkgs.nixlore.dev>
References: <25980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25980#issuecomment-312527957
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added docs about bundlerApp - it seems presumptuous at this point to say "bundlerEnv is deprecated" - especially since there are several derivations that use it. Once this lands, perhaps a survey to see if bundlerEnv can be replaced by bundlerApp and if not, what shortcomings exist to be addressed.
