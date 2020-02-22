From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix R
Date: Sat, 22 Feb 2020 23:40:42 +0000
Message-ID: <80759.c590009296@nixpkgs.nixlore.dev>
In-Reply-To: <80759@nixpkgs.nixlore.dev>
References: <80759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80759#issuecomment-590009296
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although that's probably not relevant, since the value has already lost precision before the mod is calculated, so there should be a warning.

I do still think that it makes sense to suppress the test until it's fixed upstream. It's arguably no worse than the version before the test was added.
