From: "rdnetto4" <rdnetto4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel: shrink output size / closure
Date: Thu, 15 Nov 2018 00:01:40 +0000
Message-ID: <43813.c438864589@nixpkgs.nixlore.dev>
In-Reply-To: <43813@nixpkgs.nixlore.dev>
References: <43813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43813#issuecomment-438864589
X-GitHub-Login: rdnetto4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From that description it is not clear to me that the embedded JDK isn’t used at runtime for the bazel tool. It only describes that no fallback for compilation of Java code with bazel.

AIUI, Bazel still has an embedded JDK (for running with), but the motivation for the change is so that they can use a cutdown/minimal JDK rather than a full-size one.
