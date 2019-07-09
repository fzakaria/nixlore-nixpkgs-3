From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saml2aws: 2.10.0 -> 2.15.0
Date: Tue, 09 Jul 2019 07:52:58 +0000
Message-ID: <64468.r259324034@nixpkgs.nixlore.dev>
In-Reply-To: <64468@nixpkgs.nixlore.dev>
References: <64468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64468#pullrequestreview-259324034
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

you will need to update the sha256 hash in fetchFromGitHub else it won't match the new bersion.
You didn't realize because nix had the hash in cache and didn't try to redownload it.
I recommand to change one character in the hash and update it with the hash retruned in the error
