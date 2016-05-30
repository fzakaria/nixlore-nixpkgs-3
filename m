From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs is increasing with each Haskell LTS release for 400+ Kb
Date: Mon, 30 May 2016 18:48:53 +0000
Message-ID: <14897.c222540326@nixpkgs.nixlore.dev>
In-Reply-To: <14897@nixpkgs.nixlore.dev>
References: <14897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14897#issuecomment-222540326
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We would want to use immutable references here. Apart from that, AFAIK the main difference is whether you need to compile curl, unzip, etc. during evalutation (e.g. --dry-run).
