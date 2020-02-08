From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qttools: Add qtdeclarative to buildInputs
Date: Sat, 08 Feb 2020 20:35:31 +0000
Message-ID: <79558.c583774397@nixpkgs.nixlore.dev>
In-Reply-To: <79558@nixpkgs.nixlore.dev>
References: <79558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79558#issuecomment-583774397
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ouch! That's a lot of rebuilds. To be expected though. Might be worth checking whether there are any other missing dependencies so we can sneak them all in in one go.
