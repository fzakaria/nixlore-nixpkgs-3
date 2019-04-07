From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.13.5 -> 1.14.0
Date: Sun, 07 Apr 2019 15:17:13 +0000
Message-ID: <59119.c480599078@nixpkgs.nixlore.dev>
In-Reply-To: <59119@nixpkgs.nixlore.dev>
References: <59119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59119#issuecomment-480599078
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

building the docs failed with the following cryptic error message:

```
!!! Error in ./hack/update-generated-docs.sh:36
  Error in ./hack/update-generated-docs.sh:36. 'make -C "${KUBE_ROOT}" WHAT="${BINS[*]}"' exited with status 2
Call stack:
  1: ./hack/update-generated-docs.sh:36 main(...)
Exiting with status 1

```
