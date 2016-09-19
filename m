From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Output indices
Date: Mon, 19 Sep 2016 15:57:08 +0000
Message-ID: <18760.c248034649@nixpkgs.nixlore.dev>
In-Reply-To: <18760@nixpkgs.nixlore.dev>
References: <18760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18760#issuecomment-248034649
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1, I assume `store-paths.xz` includes all build-time outputs, so we don't need to depend on any of these magic `outputIndex`, but just filter on store path suffix.
