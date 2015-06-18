From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Merge pure-darwin stdenv
Date: Thu, 18 Jun 2015 16:54:52 +0000
Message-ID: <8363.c113218573@nixpkgs.nixlore.dev>
In-Reply-To: <8363@nixpkgs.nixlore.dev>
References: <8363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8363#issuecomment-113218573
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given the breakages, would it make sense to merge pure-darwin in as a separate stdenv for now? Having it in the same branch would already make it easier to maintain, and it would also allow darwin users who want/need stability to use the existing impure stdenv until PD is ready.
