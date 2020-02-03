From: "anna328p" <anna328p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vvvvvv: init at 2.3-git-2020-11-22
Date: Mon, 03 Feb 2020 21:51:25 +0000
Message-ID: <79068.c581636139@nixpkgs.nixlore.dev>
In-Reply-To: <79068@nixpkgs.nixlore.dev>
References: <79068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79068#issuecomment-581636139
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The derivation now renames the Make and Play data file to `mapdata.zip` which has a different store path, and creates a wrapper that launches VVVVVV with the path to the correct file.
