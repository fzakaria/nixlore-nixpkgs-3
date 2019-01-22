From: "robinp" <robinp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add gzip and gnutar to default bazel-bash tools.
Date: Tue, 22 Jan 2019 14:10:45 +0000
Message-ID: <54459.c456412453@nixpkgs.nixlore.dev>
In-Reply-To: <54459@nixpkgs.nixlore.dev>
References: <54459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54459#issuecomment-456412453
X-GitHub-Login: robinp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ivegotasthma thanks, the issue 
```
+ git clone git://github.com/bazelbuild/rules_scala /build/output/external/io_bazel_rules_scala
  Cloning into '/build/output/external/io_bazel_rules_scala'...
  fatal: unable to look up github.com (port 9418) (Name or service not known)
```
seems unrelated.

@NinjaTrappeur thanks, will try that invocation!

@GrahamcOfBorg build bazel.tests
