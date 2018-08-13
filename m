From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydra: 2017-11-21 -> 2018-08-07
Date: Mon, 13 Aug 2018 20:36:21 +0000
Message-ID: <44841.c412655117@nixpkgs.nixlore.dev>
In-Reply-To: <44841@nixpkgs.nixlore.dev>
References: <44841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44841#issuecomment-412655117
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I approve, with one comment and the desire for one other reviewer, since it's Hydra and Hydra is scary. :P 

Why does the test need these extra systemPackages jq and bash? Shouldn't the module be taking care of that anyway?
