From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-manual: Include all modules in documentation generation
Date: Sun, 23 Sep 2018 18:29:22 +0000
Message-ID: <47177.c423837031@nixpkgs.nixlore.dev>
In-Reply-To: <47177@nixpkgs.nixlore.dev>
References: <47177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47177#issuecomment-423837031
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just my unfamiliarity. I somehow was convinced that the modules argument was not injected into each module by `evalModules` so that's why I evalled `<nixos-config>` instead.   If `modules` is indeed passed as a parameter than that is indeed a more elegant solution and will also not break CI. I'll investigate tomorrow. Thanks for the feedback!
