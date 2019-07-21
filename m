From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grafana - Migration failed err: pq: relation \"UQE_user_login\" already exists"
Date: Sun, 21 Jul 2019 12:11:48 +0000
Message-ID: <64281.c513548294@nixpkgs.nixlore.dev>
In-Reply-To: <64281@nixpkgs.nixlore.dev>
References: <64281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64281#issuecomment-513548294
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ekbfh As mentioned in the linked workaround your two options are to either pin `postgresql` to a version which this bug doesn't exist, or execute the commands linked in the workaround.

Please let us know if you need help on either of those solutions.
