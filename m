From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bazel: take into account system wide bazelrc configuration if it exists
Date: Wed, 04 Dec 2019 15:01:35 +0000
Message-ID: <74976.c561684186@nixpkgs.nixlore.dev>
In-Reply-To: <74976@nixpkgs.nixlore.dev>
References: <74976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74976#issuecomment-561684186
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can this PR replace the `wrapProgram "$out/bin/bazel" --add-flags --server_javabase="${runJdk}"` with adding that flag to the bazelrc as well, so we at least only use one way to configure the nixpkgs-style bazel?
