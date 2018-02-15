From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] caffe2: init at 0.8.1
Date: Thu, 15 Feb 2018 20:48:57 +0000
Message-ID: <34956.rc168603633@nixpkgs.nixlore.dev>
In-Reply-To: <34956.patch.9b267dd3e772@nixpkgs.nixlore.dev>
References: <34956@nixpkgs.nixlore.dev> <34956.patch.9b267dd3e772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34956#discussion_r168603633
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/caffe2/update_clang_cvtsh_bugfix.patch b/pkgs/development/libraries/science/math/caffe2/update_clang_cvtsh_bugfix.patch
> @@ -0,0 +1,55 @@
> +diff --git a/caffe2/perfkernels/cvtsh_ss_bugfix.h b/caffe2/perfkernels/cvtsh_ss_bugfix.h

Is there an external source for this patch? It is generally preferred to fetch patches (using e.g., `fetchpatch`).
