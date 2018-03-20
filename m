From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: 2.4.29 -> 2.4.32
Date: Tue, 20 Mar 2018 13:16:22 +0000
Message-ID: <37406.c374593144@nixpkgs.nixlore.dev>
In-Reply-To: <37406@nixpkgs.nixlore.dev>
References: <37406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37406#issuecomment-374593144
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I change anything that's over 100 rebuilds on any platform to staging (the red tag). Feel free to switch back if you disagree. The commit is based on the merge base of master and staging so it's safe to move it without pinging a bunch of code owners.
