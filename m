From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages_7.migraphx: namespace TensorFlow protobuf descriptors
Date: Tue, 22 Dec 2026 13:42:08 +0000
Message-ID: <604847.rc5018021469@nixpkgs.nixlore.dev>
In-Reply-To: <604847.patch.9897390928bf@nixpkgs.nixlore.dev>
References: <604847@nixpkgs.nixlore.dev> <604847.patch.9897390928bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604847#discussion_r5018021469
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222134208.uiUeYw7vO718jE7bDc0qB5uiYO0nwRrsqLBd6z5mDdY@z>

> diff --git a/pkgs/development/rocm-modules/7/migraphx/default.nix b/pkgs/development/rocm-modules/7/migraphx/default.nix

Worth creating a patch when this much change is needed. 

Existing work:
- https://github.com/ROCm/AMDMIGraphX/pull/5333 works if the CMakeList.txt changes are duplicated against 7.2.4 and would pass the test
- https://github.com/ROCm/AMDMIGraphX/pull/5579 applies but does not pass the test.

Haven't looked farther than that.
