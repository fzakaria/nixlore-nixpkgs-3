From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to acquire RNG protocol: Not Found
Date: Wed, 29 Apr 2020 04:48:26 +0000
Message-ID: <72773.c620986603@nixpkgs.nixlore.dev>
In-Reply-To: <72773@nixpkgs.nixlore.dev>
References: <72773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72773#issuecomment-620986603
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any chance the fix will make it into 20.03?

Currently the fix has no backport PR for 20.03. Given that 20.03 strives for stability, I suspect that a backport could introduce unwanted breakage on 20.03. Keep in  mind that this is a purely cosmetic issue and IMO does not warrant a backport. On the other hand, feel free to create a backport PR and discuss it there.
