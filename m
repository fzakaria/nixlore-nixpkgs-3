From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.matplotlib: enable tk backend by default
Date: Mon, 03 Dec 2018 19:02:32 +0000
Message-ID: <51344.c443828889@nixpkgs.nixlore.dev>
In-Reply-To: <51344@nixpkgs.nixlore.dev>
References: <51344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51344#issuecomment-443828889
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I had the same idea, but if we really believed that matplotlib should have no windowed interactive backends by default, we would also want to disable cocoa on darwin by default...
