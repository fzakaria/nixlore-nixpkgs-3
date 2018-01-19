From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos: doc: implement related packages in the manual (again)
Date: Fri, 19 Jan 2018 14:10:05 +0000
Message-ID: <33898.c358975979@nixpkgs.nixlore.dev>
In-Reply-To: <33898@nixpkgs.nixlore.dev>
References: <33898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33898#issuecomment-358975979
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will `relatedPackages` cover cases like `python3Packages.requests`? What will happen if a relatedPackage is deleted, and the reference is left dangling?
