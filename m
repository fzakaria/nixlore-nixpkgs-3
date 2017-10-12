From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] home-manager:init at 2017-10-11
Date: Thu, 12 Oct 2017 15:45:07 +0000
Message-ID: <30330.c336178785@nixpkgs.nixlore.dev>
In-Reply-To: <30330@nixpkgs.nixlore.dev>
References: <30330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30330#issuecomment-336178785
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be really nice to have Home Manager be installable directly from Nixpkgs but I've avoided it thus far due to the general difficulty posed by keeping the modules up-to-date. Basically, whenever something changes in the Home Manager modules we'd have to bump the version of the Nixpkgs package. Maybe it is not a big problem for Nixpkgs unstable but once it ends up in a stable version things get trickier, I guess.
