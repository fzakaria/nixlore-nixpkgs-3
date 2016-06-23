From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv baseHash
Date: Thu, 23 Jun 2016 14:35:57 +0000
Message-ID: <16452.c228069988@nixpkgs.nixlore.dev>
In-Reply-To: <16452@nixpkgs.nixlore.dev>
References: <16452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16452#issuecomment-228069988
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair enough, I just picker an alternative name to avoid breaking back-compat. Do you have any shorted name in mind by any chance ? `stripHash` is pretty much perfect in terms of shortness and meaning.

If not I'll use `storePathToName`
