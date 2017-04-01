From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc python: advise against withPackages
Date: Sat, 01 Apr 2017 18:28:39 +0000
Message-ID: <24537.c290938314@nixpkgs.nixlore.dev>
In-Reply-To: <24537@nixpkgs.nixlore.dev>
References: <24537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24537#issuecomment-290938314
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej `python.withPackages` + namespace packages + Python 2.x => collisions. 

All other situations work fine.
