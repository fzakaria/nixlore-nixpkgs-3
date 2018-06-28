From: "jirkadanek" <jirkadanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel: 0.13.0 -> 0.15.0
Date: Thu, 28 Jun 2018 18:51:14 +0000
Message-ID: <42735.c401136556@nixpkgs.nixlore.dev>
In-Reply-To: <42735@nixpkgs.nixlore.dev>
References: <42735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42735#issuecomment-401136556
X-GitHub-Login: jirkadanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot compile envoy with this 0.15

    $ git clone git@github.com:envoyproxy/envoy.git
    $ cd envoy

    $ bazel build --verbose_failures --worker_verbose
    INFO: Analysed 0 targets (0 packages loaded).
    INFO: Found 0 targets...
    ERROR: Process exited with status 126: Process exited with status 126
    /bin/sh: bazel/get_workspace_status: /bin/bash: bad interpreter: No such file or directory
    INFO: Elapsed time: 0.110s, Critical Path: 0.01s
    FAILED: Build did NOT complete successfully
