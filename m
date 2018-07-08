From: "q3k" <q3k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request/idea: gvisor
Date: Sun, 08 Jul 2018 07:29:37 +0000
Message-ID: <39889.c403268705@nixpkgs.nixlore.dev>
In-Reply-To: <39889@nixpkgs.nixlore.dev>
References: <39889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39889#issuecomment-403268705
X-GitHub-Login: q3k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've looked quickly at this, and it seems like the main limitation in implementing this is https://github.com/bazelbuild/rules_go/issues/1376 . I think we either have to patch Bazel in NixOS or any Bazel package that compiles Go to fix this...
