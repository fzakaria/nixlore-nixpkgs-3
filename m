From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-fhs-userenv: runCommand -> runCommandLocal
Date: Wed, 08 Jan 2020 15:46:18 +0000
Message-ID: <77253.c572129034@nixpkgs.nixlore.dev>
In-Reply-To: <77253@nixpkgs.nixlore.dev>
References: <77253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77253#issuecomment-572129034
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know about _other_ derivations, but from my quick testing, this is faster to build locally than remotely, even when the remote machine is on gigabit network and is more powerful than the local machine.
