From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages.nix: Alias self to res, deprecating self
Date: Sun, 02 Dec 2018 20:57:27 +0000
Message-ID: <51401.c443541340@nixpkgs.nixlore.dev>
In-Reply-To: <51401@nixpkgs.nixlore.dev>
References: <51401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51401#issuecomment-443541340
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So we have `with` self, as it's usually named. That's like some class-based object oriented languages.
I don't think we should do that here, but that's a separate issue.
