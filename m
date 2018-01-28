From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] misc cross fixes, batch 4
Date: Sun, 28 Jan 2018 16:35:45 +0000
Message-ID: <34198.c361075911@nixpkgs.nixlore.dev>
In-Reply-To: <34198@nixpkgs.nixlore.dev>
References: <34198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34198#issuecomment-361075911
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The glib change caused a mass failure on Darwin: https://hydra.nixos.org/build/68330165  Anyone has an idea what configure parameter is best to pass if targeting Darwin?  @LnL7   Not passing any seemed to be OK on Hydra (that was so before this PR).
