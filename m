From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel: 0.24.0 -> 0.25.1
Date: Thu, 09 May 2019 21:50:57 +0000
Message-ID: <61097.c491081558@nixpkgs.nixlore.dev>
In-Reply-To: <61097@nixpkgs.nixlore.dev>
References: <61097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61097#issuecomment-491081558
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sadly, @groodt didn’t add a comment where he got the link to the tarball from when he added the artifact, and I have not the slightest idea where to search for it …

During `postInstall`, it attempts to run some test builds using the `WORKSPACE`. For `0.24.1` which I helped with, it's here:
https://github.com/bazelbuild/bazel/blob/f092ec388a4b58788285b928c86f0f81561d4be4/WORKSPACE#L120
