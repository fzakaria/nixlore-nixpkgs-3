From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask-oldsessions: init at 0.10
Date: Sun, 15 Apr 2018 10:16:05 +0000
Message-ID: <38787.c381395226@nixpkgs.nixlore.dev>
In-Reply-To: <38787@nixpkgs.nixlore.dev>
References: <38787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38787#issuecomment-381395226
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As an overlay it would be more effort to maintain

I don't see why.

> would not have the benefits of binary substitutions

Most of the PRs consisting of C libraries were already merged anyway. These profit the most from binary substitution.
The more problematic packages seem to be related to `sagenb`. How important is `sagenb` for distributing a functional `sage` environment?
