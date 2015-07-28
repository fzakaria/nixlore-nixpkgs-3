From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix bazel package
Date: Tue, 28 Jul 2015 11:10:33 +0000
Message-ID: <9008.c125561176@nixpkgs.nixlore.dev>
In-Reply-To: <9008@nixpkgs.nixlore.dev>
References: <9008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9008#issuecomment-125561176
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have a passthrough variable which designates the java home inside of the
jdk called home. So just set JAVA_HOME=${jdk.home} and it should work for
both jdks.

On Tue, Jul 28, 2015, 04:23 Rob Vermaas notifications@github.com wrote:

> Can we make openjdk the default jdk for bazel?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/9008#issuecomment-125498022.
