From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.diofant: init at 0.10.0
Date: Sat, 27 Jul 2019 10:49:54 +0000
Message-ID: <65234.c515674969@nixpkgs.nixlore.dev>
In-Reply-To: <65234@nixpkgs.nixlore.dev>
References: <65234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65234#issuecomment-515674969
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I we don't want to run the tests because they take an hour, why have anything
tests related in the expression at all?

These are setup dependencies. Should I put all of them in `nativeBuildInputs`?
