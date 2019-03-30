From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.22.0 -> 0.24.0
Date: Sat, 30 Mar 2019 11:32:26 +0000
Message-ID: <58147.c478237354@nixpkgs.nixlore.dev>
In-Reply-To: <58147@nixpkgs.nixlore.dev>
References: <58147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58147#issuecomment-478237354
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I enabled partial darwin sandboxing there to get an overview of what still needs fixing, like this case.

Is the configuration available anywhere? Nothing jumps to my eye in https://github.com/NixOS/ofborg.

We're trying to repro the failure in ofborg on our laptops but we can't get the same errors. At least we now know it's a sandbox error due to jdk linking in all system libraries and we also know how come it doesn't cause any issues in hydra, but since neither of us can trigger darwin builds on ofborg it's still very hard for us to debug the derivation.
