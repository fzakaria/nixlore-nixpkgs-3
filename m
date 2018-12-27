From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pyqt5: make qtwebkit optional, disable by default
Date: Thu, 27 Dec 2018 23:17:10 +0000
Message-ID: <51846.c450250583@nixpkgs.nixlore.dev>
In-Reply-To: <51846@nixpkgs.nixlore.dev>
References: <51846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51846#issuecomment-450250583
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having two different version used by libraries is going to cause trouble. Looking at the changeset, they're the webkit one is only used in applications. It may still cause a collision there, but that is easily solvable by overriding the package set.
