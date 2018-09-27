From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oraclejdk: remove version 10
Date: Thu, 27 Sep 2018 14:46:35 +0000
Message-ID: <47375.c425120906@nixpkgs.nixlore.dev>
In-Reply-To: <47375@nixpkgs.nixlore.dev>
References: <47375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47375#issuecomment-425120906
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`eclipses` and `bazel_jdk10` depend on `jdk10`. Maybe we should wait for `openjdk11` and/or mark jdk 10 as insecure (#47321) before merging this PR.
