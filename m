From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: fix the wheel package
Date: Thu, 16 Jun 2016 09:24:05 +0000
Message-ID: <16267.c226433750@nixpkgs.nixlore.dev>
In-Reply-To: <16267@nixpkgs.nixlore.dev>
References: <16267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16267#issuecomment-226433750
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Furthermore, we only need the exception for the packages that are needed by `bootstrapped-pip`, which we have now included (except for argparse but who cares)
