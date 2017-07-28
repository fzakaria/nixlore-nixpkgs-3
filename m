From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.locustio: use flask 0.10.1 instead of 0.12 which broke tests.
Date: Fri, 28 Jul 2017 11:49:01 +0000
Message-ID: <27712.c318632123@nixpkgs.nixlore.dev>
In-Reply-To: <27712@nixpkgs.nixlore.dev>
References: <27712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27712#issuecomment-318632123
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the purpose was to fix `octoprint`, then within that closure the older `flask` could be used. Are you sure the older `flask` is absolutely needed? Is there an issue upstream?
