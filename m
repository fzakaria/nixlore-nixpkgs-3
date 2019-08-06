From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Very slow evaluation and huge RAM usage with many nixos-containers
Date: Tue, 06 Aug 2019 16:13:29 +0000
Message-ID: <65690.c518738801@nixpkgs.nixlore.dev>
In-Reply-To: <65690@nixpkgs.nixlore.dev>
References: <65690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65690#issuecomment-518738801
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it still uses the imported config. Now i understand what you mean. Thanks!

Build takes now only 1m42.618s and uses less than 20 GB RAM!
