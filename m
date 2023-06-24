From: "seh" <seh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel fails to execute in a project containing a .bazelversion file
Date: Sat, 24 Jun 2023 14:44:08 +0000
Message-ID: <80950.c1605560893@nixpkgs.nixlore.dev>
In-Reply-To: <80950@nixpkgs.nixlore.dev>
References: <80950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80950#issuecomment-1605560893
X-GitHub-Login: seh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I find that this problem persists today when I have a _.bazelversion_ file dominated by a _WORKSPACE.bazel_ file. Invoking _bazelisk_ instead of _bazel_ works, but that's not supposed to be necessary.
