From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomplate: init at 3.5.0
Date: Tue, 03 Sep 2019 11:59:18 +0000
Message-ID: <67615.c527427535@nixpkgs.nixlore.dev>
In-Reply-To: <67615@nixpkgs.nixlore.dev>
References: <67615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67615#issuecomment-527427535
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the PR to use `fetchFromGithub` instead of `fetchgit`, to make it more deterministic
