From: "tenten8401" <tenten8401@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lutris: init at 0.4.18
Date: Wed, 18 Jul 2018 19:11:16 +0000
Message-ID: <42075.c406042408@nixpkgs.nixlore.dev>
In-Reply-To: <42075@nixpkgs.nixlore.dev>
References: <42075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42075#issuecomment-406042408
X-GitHub-Login: tenten8401
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I think it's related to the LD_LIBRARY_PATH. If I tell Lutris to use the version of Wine that's included in the package instead of the one it's downloaded, it seems to work as expected, except for the fact that the Wine Staging included in NixOS currently has certificate authority issues.
