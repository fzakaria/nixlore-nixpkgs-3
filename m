From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildkite-agent-metrics: init at 5.1.0
Date: Sat, 23 May 2020 08:34:44 +0000
Message-ID: <69074.c633007543@nixpkgs.nixlore.dev>
In-Reply-To: <69074@nixpkgs.nixlore.dev>
References: <69074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69074#issuecomment-633007543
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@craigem your PR should have eventually two commits:
```
maintainers: add <me>
<package-name>: init at <version>
```
As for the CI error, just make sure you don't put a typo in that `maintainers-list.nix` file and you will pass the CI, it's not that hard.
