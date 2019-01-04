From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.glom: init at 18.3.1
Date: Fri, 04 Jan 2019 23:57:03 +0000
Message-ID: <51179.c451604223@nixpkgs.nixlore.dev>
In-Reply-To: <51179@nixpkgs.nixlore.dev>
References: <51179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51179#issuecomment-451604223
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I honestly don't think it's that important at this point to have it as an application in all-packages.nix.
@Ma27 Any thoughts?

As the package states to be a "library first" I personally think that no top-level alias is needed, especially if it's still "under construction" (an "unstable" CLI is acceptable IMHO, but "under construction" is even worse).

IIRC the top-level alias makes sense if you want to package an application which happens to be python based and is not intended to be a library, but correct me if I'm wrong :D
