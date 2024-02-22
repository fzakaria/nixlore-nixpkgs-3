From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage does not work with private/ssh dependencies
Date: Thu, 22 Feb 2024 23:47:20 +0000
Message-ID: <37010.c1960524331@nixpkgs.nixlore.dev>
In-Reply-To: <37010@nixpkgs.nixlore.dev>
References: <37010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37010#issuecomment-1960524331
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checkout https://github.com/ipetkov/crane/ as an alternative to `buildRustPackage`, you should be able to use private repositories with it (according to https://github.com/ipetkov/crane/issues/332).
