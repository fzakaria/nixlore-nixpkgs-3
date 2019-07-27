From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.diofant: init at 0.10.0
Date: Sat, 27 Jul 2019 10:38:35 +0000
Message-ID: <65234.r267464502@nixpkgs.nixlore.dev>
In-Reply-To: <65234@nixpkgs.nixlore.dev>
References: <65234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65234#pullrequestreview-267464502
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please don't vertically align the `=` in `meta`. It's a style that isn't maintained in nixpkgs.

Additionally, the declaration of testing dependencies in the expression looks incomplete
* https://github.com/diofant/diofant/blob/v0.10.0/setup.cfg#L40
* https://github.com/diofant/diofant/blob/v0.10.0/setup.cfg#L58

I we don't want to run the tests because they take an hour, why have anything
tests related in the expression at all?
