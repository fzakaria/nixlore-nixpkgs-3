From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross Compiling linux_latest fails with 'crossDrv' missing.
Date: Fri, 30 Jun 2017 21:35:14 +0000
Message-ID: <24388.c312378078@nixpkgs.nixlore.dev>
In-Reply-To: <24388@nixpkgs.nixlore.dev>
References: <24388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24388#issuecomment-312378078
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/26805 will take non-runnable binaries off the path, which should fix that. https://github.com/obsidiansystems/nixpkgs/tree/linux-cross-overhaul is a WIP branch to fix other linux stuff.
