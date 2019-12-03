From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.mlflow: init at 1.4.0
Date: Tue, 03 Dec 2019 20:31:40 +0000
Message-ID: <74091.c561344167@nixpkgs.nixlore.dev>
In-Reply-To: <74091@nixpkgs.nixlore.dev>
References: <74091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74091#issuecomment-561344167
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer ah, I didn't know about `toPythonApplication`, neat! I think this resolves the issue for now as I believe `mlflow` only uses `subprocess` when used as an cmdline app, but I'm about to do more testing to verify. If I'm right, this should be good for final review & ready for merge after `gunicorn` is merged from `staging-next`.
