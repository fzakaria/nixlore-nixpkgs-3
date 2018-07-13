From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: fix darwin build on hydra
Date: Fri, 13 Jul 2018 16:58:11 +0000
Message-ID: <42832.r137111594@nixpkgs.nixlore.dev>
In-Reply-To: <42832@nixpkgs.nixlore.dev>
References: <42832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42832#pullrequestreview-137111594
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I left a few comments why I reverted the commit. I honestly don’t see the reason for all this code from the documentation, except that bazel apperently doesn’t work on Darwin (which I cannot check, because I don’t own a machine by Apple).

There should definitely also be a test in place that can test bazel on Darwin automatically (which ofborg can then check).
