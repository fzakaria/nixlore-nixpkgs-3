From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Run nixpkgs-lint in travis
Date: Tue, 02 Aug 2016 21:12:52 +0000
Message-ID: <17458.c237045722@nixpkgs.nixlore.dev>
In-Reply-To: <17458@nixpkgs.nixlore.dev>
References: <17458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17458#issuecomment-237045722
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ideal would be for the linter to only warn about lines you've touched, but that seems tricky.

Then we can whittle down the overall number of lint errors and also make it hard to add new ones.
