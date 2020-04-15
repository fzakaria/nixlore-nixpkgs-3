From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: re-enable tests
Date: Wed, 15 Apr 2020 03:40:55 +0000
Message-ID: <85020.c613797907@nixpkgs.nixlore.dev>
In-Reply-To: <85020@nixpkgs.nixlore.dev>
References: <85020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85020#issuecomment-613797907
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't actually do anything. If you try to build it locally, you will see that the tests aren't running.

You need to set `-DBUILD_TESTING=ON` and `-DWITH_CUNIT=ON` for it to run. You will then see the tests run although they do not pass.
