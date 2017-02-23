From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pygments: 2.1.3 -> 2.2.0
Date: Thu, 23 Feb 2017 16:42:38 +0000
Message-ID: <22863.c282047822@nixpkgs.nixlore.dev>
In-Reply-To: <22863@nixpkgs.nixlore.dev>
References: <22863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22863#issuecomment-282047822
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh you can simply `sed` out the hard dependency in `searx` (done for some of the other dependencies, too)
