From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qualia: init at 1.0.0
Date: Sat, 07 Jan 2017 20:15:31 +0000
Message-ID: <21740.c271107254@nixpkgs.nixlore.dev>
In-Reply-To: <21740@nixpkgs.nixlore.dev>
References: <21740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21740#issuecomment-271107254
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, adding `doCheck = false;` now is fine. Do you want to maintain this package? If so, you can add the maintainer field. Don't forget to squash the commits eventually.
