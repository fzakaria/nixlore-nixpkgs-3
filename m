From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests: use hostPlatform.system instead of builtins.currentSystem
Date: Sat, 10 Nov 2018 03:35:14 +0000
Message-ID: <50028.c437555134@nixpkgs.nixlore.dev>
In-Reply-To: <50028@nixpkgs.nixlore.dev>
References: <50028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50028#issuecomment-437555134
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a failure for `buildPlatform` too… let's try `hostPlatform`?
