From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mgba: 0.3.1 -> git 20160325
Date: Fri, 25 Mar 2016 18:31:41 +0000
Message-ID: <14205.c201407667@nixpkgs.nixlore.dev>
In-Reply-To: <14205@nixpkgs.nixlore.dev>
References: <14205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14205#issuecomment-201407667
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw, the `isnan` problem is due to it being moved into the `std` namespace; you could "fix" it by ad-hoc patching.
