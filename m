From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages_7.migraphx: namespace TensorFlow protobuf descriptors
Date: Tue, 22 Dec 2026 13:44:47 +0000
Message-ID: <604847.rc5018056726@nixpkgs.nixlore.dev>
In-Reply-To: <604847.rc5018021469@nixpkgs.nixlore.dev>
References: <604847@nixpkgs.nixlore.dev> <604847.rc5018021469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604847#discussion_r5018056726
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/7/migraphx/default.nix b/pkgs/development/rocm-modules/7/migraphx/default.nix

@Flakebi the pr test fails if only `protobuf` is changed to follow your suggestion. Maybe a difference between runtime use and development against the raw output?
