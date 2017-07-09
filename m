From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of depending on OSXPrivateSDK headers in runtime closures
Date: Sun, 09 Jul 2017 20:53:08 +0000
Message-ID: <26710.c313954114@nixpkgs.nixlore.dev>
In-Reply-To: <26710@nixpkgs.nixlore.dev>
References: <26710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26710#issuecomment-313954114
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remaining usages are:

- `cf-private` - how do we replace it?
- `PrivateHeaders`
- `sandbox_private.h`
- `xpc/private.h`: hopefully can be extracted from `sdk` into `apple-lib-xpc`
