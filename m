From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcstar: init at 1.7.2 + perl package dependencies
Date: Mon, 23 Mar 2020 20:03:11 +0000
Message-ID: <83021.c602826082@nixpkgs.nixlore.dev>
In-Reply-To: <83021@nixpkgs.nixlore.dev>
References: <83021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83021#issuecomment-602826082
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes now it works.

I think you can simplify the derivation by using patchShebangs (it is automatically ran after the installPhase) and fetchFromGitHub, which unpacks the source for you.
