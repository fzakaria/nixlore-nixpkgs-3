From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildBazelPackage does not work with sandbox for projects with external dependencies
Date: Sat, 25 May 2019 10:16:05 +0000
Message-ID: <61760.c495902864@nixpkgs.nixlore.dev>
In-Reply-To: <61760@nixpkgs.nixlore.dev>
References: <61760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61760#issuecomment-495902864
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nagisa have you tried setting a bogus `fetchAttrs.sha256`, because I have the impression there is a misunderstanding here.
