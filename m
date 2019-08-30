From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to install latest version of aws-cli?
Date: Fri, 30 Aug 2019 18:10:30 +0000
Message-ID: <67285.c526697097@nixpkgs.nixlore.dev>
In-Reply-To: <67285@nixpkgs.nixlore.dev>
References: <67285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67285#issuecomment-526697097
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install attributes using the attribute names, so `nix-env -iA awscli`. Ensure your channel is up to date as well.
