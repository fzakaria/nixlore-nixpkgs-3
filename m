From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Factorio downloads fail to login
Date: Wed, 12 Sep 2018 23:01:10 +0000
Message-ID: <46267.c420826314@nixpkgs.nixlore.dev>
In-Reply-To: <46267@nixpkgs.nixlore.dev>
References: <46267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46267#issuecomment-420826314
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They added auth via querystring to the download urls. Here's my quickly done set of changes: https://github.com/NixOS/nixpkgs/pull/46586
