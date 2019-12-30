From: "cust0dian-old" <cust0dian-old@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bandwhich: init at 0.6.0
Date: Mon, 30 Dec 2019 17:30:14 +0000
Message-ID: <76689.r337179247@nixpkgs.nixlore.dev>
In-Reply-To: <76689@nixpkgs.nixlore.dev>
References: <76689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76689#pullrequestreview-337179247
X-GitHub-Login: cust0dian-old
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build on Darwin fails due to missing Security; I've added suggestions below on how to add a dependency on it (let me know if you'd rather see a PR to your fork).

After applying these the build seems to finish successfully (although `what` itself seems to be broken under macOS right now: https://github.com/imsnif/what/issues/31).
