From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buku: 3.8 -> 4.1
Date: Mon, 28 Jan 2019 23:06:54 +0000
Message-ID: <54838.c458338744@nixpkgs.nixlore.dev>
In-Reply-To: <54838@nixpkgs.nixlore.dev>
References: <54838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54838#issuecomment-458338744
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build is failing. Why did you check the checkmark that you built and tested it with an enabled sandbox if that can't be true? I guess maybe it could be that you have an overlay that disables tests of everything, if so you should disable that for submitting PRs.
