From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf4: Disable some flaky tests
Date: Mon, 30 Sep 2019 20:25:32 +0000
Message-ID: <70080.c536736277@nixpkgs.nixlore.dev>
In-Reply-To: <70080@nixpkgs.nixlore.dev>
References: <70080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70080#issuecomment-536736277
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this PR should have no effect on Linux in its current form. We might want to try the suggestions in the other PR, such as limiting parallelism or disabling it altogether.
