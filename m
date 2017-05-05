From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] watson: init at 1.4.0
Date: Fri, 05 May 2017 05:16:42 +0000
Message-ID: <25296.c299376953@nixpkgs.nixlore.dev>
In-Reply-To: <25296@nixpkgs.nixlore.dev>
References: <25296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25296#issuecomment-299376953
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pytest_mock` needs `setuptools_scm` as `buildInput` but its missing in the current PR. Can you confirm you have a) pushed the latest expression and b) are really using the sandbox?
