From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix ruby path in gitAndTools.hub
Date: Wed, 22 Oct 2014 07:52:09 +0000
Message-ID: <4575.c60048368@nixpkgs.nixlore.dev>
In-Reply-To: <4575@nixpkgs.nixlore.dev>
References: <4575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4575#issuecomment-60048368
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ouch, then a have a deterministicness problem. I just rebuilt the derivation (deleted it with nix-store --delete, then rebuilt it), and I got the same result. Could you do the same and confirm and confirm nothing changes ? I'd like to understand why we get different results.
