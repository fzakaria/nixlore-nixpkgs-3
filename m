From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ecryptfs nixos test fails due to ecryptfs-migrate-home failure
Date: Wed, 25 Apr 2018 23:49:30 +0000
Message-ID: <39510.c384468549@nixpkgs.nixlore.dev>
In-Reply-To: <39510@nixpkgs.nixlore.dev>
References: <39510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39510#issuecomment-384468549
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be that the `lsof` release 4.90 was broken: https://github.com/NixOS/nixpkgs/issues/39496
