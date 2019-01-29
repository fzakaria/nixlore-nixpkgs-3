From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python37Packages.dateparser tests fail
Date: Tue, 29 Jan 2019 22:34:28 +0000
Message-ID: <52766.c458734859@nixpkgs.nixlore.dev>
In-Reply-To: <52766@nixpkgs.nixlore.dev>
References: <52766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52766#issuecomment-458734859
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As long as this problem remains, the best thing to do is using `python36` for affected application. Switching to `python36` should be done in commits that don't change anything else and that reference this issue in their commit message so that they can easily be reverted.
Simply skipping the tests does not make much sense since these are real incompatibilities.
