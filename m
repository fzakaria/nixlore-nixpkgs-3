From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: 2.10.1 -> 2.16.1
Date: Mon, 08 Aug 2016 21:00:23 +0000
Message-ID: <17429.c238375693@nixpkgs.nixlore.dev>
In-Reply-To: <17429@nixpkgs.nixlore.dev>
References: <17429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17429#issuecomment-238375693
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jpierre03 typically only bugfixes are backported to stable. 

You can still use this version on stable by either cherry-picking the commit yourself, or pointing NIX_PATH to a checkout of master.
