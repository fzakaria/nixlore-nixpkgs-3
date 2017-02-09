From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildbot: 0.9.0.post1 -> 0.9.3
Date: Thu, 09 Feb 2017 15:21:17 +0000
Message-ID: <22297.c278673130@nixpkgs.nixlore.dev>
In-Reply-To: <22297@nixpkgs.nixlore.dev>
References: <22297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22297#issuecomment-278673130
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh updated `treq` to explicitly disable tests and commented with the error.  I have another PR in the works which addresses broken tests with buildbot dependencies (including treq), so hopefully this will not block merging, and we can fix iteratively.
