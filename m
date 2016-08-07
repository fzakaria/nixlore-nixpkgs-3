From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hello: Removes doCheck = false
Date: Sun, 07 Aug 2016 09:49:18 +0000
Message-ID: <17573.c238073395@nixpkgs.nixlore.dev>
In-Reply-To: <17573@nixpkgs.nixlore.dev>
References: <17573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17573#issuecomment-238073395
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing the line doesn't change anything, really, as `false` is the default. Keeping it typically signifies the checks didn't work at some point. Here it was done in ec5b66eb.
