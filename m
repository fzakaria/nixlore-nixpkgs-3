From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: fix the wheel package
Date: Thu, 16 Jun 2016 09:22:42 +0000
Message-ID: <16267.c226433435@nixpkgs.nixlore.dev>
In-Reply-To: <16267@nixpkgs.nixlore.dev>
References: <16267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16267#issuecomment-226433435
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's right. But simply disabling catchConflicts in a package won't work I think, because packages that will depend on say wheel or pip will also have the issue.
