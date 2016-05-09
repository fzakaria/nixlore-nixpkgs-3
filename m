From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.combine: also patch `texmfcnf.lua`
Date: Mon, 09 May 2016 13:47:48 +0000
Message-ID: <14681.c217868786@nixpkgs.nixlore.dev>
In-Reply-To: <14681@nixpkgs.nixlore.dev>
References: <14681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14681#issuecomment-217868786
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jraygauthier Sorry, I forgot about this. The main problem with my original patch was that it broke several packages: https://github.com/NixOS/nixpkgs/pull/12768. Do you have [those packages](https://hydra.nixos.org/eval/1249493#tabs-now-fail) building now after the patch?
