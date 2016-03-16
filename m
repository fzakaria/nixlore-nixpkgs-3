From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium doesn't see WideVine component needed by Netflix, even if enabled
Date: Wed, 16 Mar 2016 04:20:06 +0000
Message-ID: <8479.c197145426@nixpkgs.nixlore.dev>
In-Reply-To: <8479@nixpkgs.nixlore.dev>
References: <8479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8479#issuecomment-197145426
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried the `google-chrome` package, and that worked. Comparing `chrome://plugins`, there's an obvious difference: chromium doesn't show "Native Client". That might be key.
