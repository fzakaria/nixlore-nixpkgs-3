From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: 215.0.0 -> 222.0.0
Date: Tue, 30 Oct 2018 10:12:11 +0000
Message-ID: <49444.c434242992@nixpkgs.nixlore.dev>
In-Reply-To: <49444@nixpkgs.nixlore.dev>
References: <49444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49444#issuecomment-434242992
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49444&attempt_id=699403ad-f073-436b-a8b1-fac39f57c770)

Attempted: google-cloud-sdk

Partial log (click to expand)
```
/nix/store/y5ajvjwp5vp7f9l0pr4yxzx6zqs7jpcw-google-cloud-sdk-222.0.0/google-cloud-sdk/bin/.bq-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/y5ajvjwp5vp7f9l0pr4yxzx6zqs7jpcw-google-cloud-sdk-222.0.0/google-cloud-sdk/bin/.git-credential-gcloud.sh-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/y5ajvjwp5vp7f9l0pr4yxzx6zqs7jpcw-google-cloud-sdk-222.0.0/google-cloud-sdk/bin/endpointscfg.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15/bin/python"
/nix/store/y5ajvjwp5vp7f9l0pr4yxzx6zqs7jpcw-google-cloud-sdk-222.0.0/google-cloud-sdk/bin/.docker-credential-gcloud-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/y5ajvjwp5vp7f9l0pr4yxzx6zqs7jpcw-google-cloud-sdk-222.0.0/google-cloud-sdk/bin/.gcloud-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/y5ajvjwp5vp7f9l0pr4yxzx6zqs7jpcw-google-cloud-sdk-222.0.0/google-cloud-sdk/bin/bootstrapping/bq.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15/bin/python"
/nix/store/y5ajvjwp5vp7f9l0pr4yxzx6zqs7jpcw-google-cloud-sdk-222.0.0/google-cloud-sdk/bin/bootstrapping/install.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15/bin/python"
/nix/store/y5ajvjwp5vp7f9l0pr4yxzx6zqs7jpcw-google-cloud-sdk-222.0.0/google-cloud-sdk/bin/bootstrapping/gsutil.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15/bin/python"
checking for references to /build in /nix/store/y5ajvjwp5vp7f9l0pr4yxzx6zqs7jpcw-google-cloud-sdk-222.0.0...
/nix/store/y5ajvjwp5vp7f9l0pr4yxzx6zqs7jpcw-google-cloud-sdk-222.0.0
```
