From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chipsec: init at 1.3.7
Date: Sun, 21 Apr 2019 15:02:28 +0000
Message-ID: <52988.c485258655@nixpkgs.nixlore.dev>
In-Reply-To: <52988@nixpkgs.nixlore.dev>
References: <52988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52988#issuecomment-485258655
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, but it loads the driver on demand. We'd have to make sure it can find it if it's in a different derivation. I don't think the package is designed to be able to look for the driver elsewhere, I can look into it.
I didn't know a better way to make the driver optional other than including it in linuxPackages and top-level. Is there?
