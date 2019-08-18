From: "lemmy" <lemmy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlaplusToolbox: 1.5.7 -> 1.6.0
Date: Sun, 18 Aug 2019 23:24:55 +0000
Message-ID: <65948.c522367629@nixpkgs.nixlore.dev>
In-Reply-To: <65948@nixpkgs.nixlore.dev>
References: <65948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65948#issuecomment-522367629
X-GitHub-Login: lemmy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW: We the upstream developers decided to bundle the JRE for a reason and now consider the JRE part of our distribution, ie. might patch it in the future.  We would thus recommend not to alter the lookup mechanism to use the JRE on the PATH.
