From: "adamtulinius" <adamtulinius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slow chromium build is blocking channels
Date: Thu, 26 Apr 2018 14:33:21 +0000
Message-ID: <39476.c384662933@nixpkgs.nixlore.dev>
In-Reply-To: <39476@nixpkgs.nixlore.dev>
References: <39476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39476#issuecomment-384662933
X-GitHub-Login: adamtulinius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Surely 3. and 4. would get the channel moving but at the cost of frustrating all chromium users. Just imagine it's your main browser, and suddenly gone from the stable release. Gonna have a shitstorm... Not sure but we might even be better off with a stalled channel for now.

OTOH NixOS 18.03 currently can't be installed on EFI hosts, but the fix is merged (https://github.com/NixOS/nixpkgs/pull/39342), just not released to the channel because of Chromium blocking the release. That's also frustrating.
