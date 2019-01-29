From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvc: init at 0.24.3
Date: Tue, 29 Jan 2019 15:49:44 +0000
Message-ID: <54530.c458591552@nixpkgs.nixlore.dev>
In-Reply-To: <54530@nixpkgs.nixlore.dev>
References: <54530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54530#issuecomment-458591552
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can simply patch the source to call `$out/bin/dvc daemon`.
