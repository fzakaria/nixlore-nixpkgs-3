From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python2Packages.legitfs: init at 0.3
Date: Thu, 26 Jan 2017 16:28:59 +0000
Message-ID: <22137.c275435188@nixpkgs.nixlore.dev>
In-Reply-To: <22137@nixpkgs.nixlore.dev>
References: <22137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22137#issuecomment-275435188
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still runs no tests, because legitfs has none

Then it needs `doCheck = false;` along with a comment stating it doesn't include tests.
