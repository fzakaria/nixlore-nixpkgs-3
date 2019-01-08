From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bazel 0.21.0
Date: Tue, 08 Jan 2019 16:04:07 +0000
Message-ID: <53412.c452352870@nixpkgs.nixlore.dev>
In-Reply-To: <53412@nixpkgs.nixlore.dev>
References: <53412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53412#issuecomment-452352870
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was brought to my attention that there exists an [undocumented built-in `java_runtime` rule](https://github.com/bazelbuild/bazel/issues/6619) that should provide the `JavaRuntimeInfo` provider and thus hopefully the last missing piece to get this working. 

https://github.com/bazelbuild/bazel/blob/master/src/main/tools/jdk.BUILD#L166-L174
