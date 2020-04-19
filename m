From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ACME test cleanups
Date: Sun, 19 Apr 2020 22:20:50 +0000
Message-ID: <85503.c616234682@nixpkgs.nixlore.dev>
In-Reply-To: <85503@nixpkgs.nixlore.dev>
References: <85503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85503#issuecomment-616234682
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's #81848; will open a manual backport PR.

cc @grahamc – might it be a good idea to backport the implementation of `specialisation.*` to 20.03, without removing `nesting`? Currently there's no way to write a configuration or test using the feature that's compatible with both 20.03 and master.
