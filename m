From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Fetch one of
Date: Sun, 16 Oct 2016 13:38:54 +0000
Message-ID: <19582.c254047465@nixpkgs.nixlore.dev>
In-Reply-To: <19582@nixpkgs.nixlore.dev>
References: <19582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19582#issuecomment-254047465
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm I wonder about having two components to your mechanism, one where we use requireFile / fetchurl / etc. directly (as @aneeshusa suggests,) and then an adapter to support the data-driven mechanism. This makes the simple case more obvious, and the complicated case a simpler addition. I think.
