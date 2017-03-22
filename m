From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] munin: 2.0.30 -> 2.0.33; for CVE-2017-6188
Date: Wed, 22 Mar 2017 22:27:40 +0000
Message-ID: <24182.c288559435@nixpkgs.nixlore.dev>
In-Reply-To: <24182@nixpkgs.nixlore.dev>
References: <24182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24182#issuecomment-288559435
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied to release-17.03 and release-16.09.

I ran the NixOS test for munin (nixos/tests/munin.nix) and also tested both branches manually by looking at the log (nothing suspicious) and that it produces graphs (in my browser).
