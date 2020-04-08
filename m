From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py3to2: fix metadata for repology
Date: Wed, 08 Apr 2020 07:04:38 +0000
Message-ID: <84669.c610788862@nixpkgs.nixlore.dev>
In-Reply-To: <84669@nixpkgs.nixlore.dev>
References: <84669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84669#issuecomment-610788862
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, this I changed on purpose. It cannot be 3to2 because otherwise `builtins.parseDrvName` will parse the version incorrectly.
