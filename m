From: "alexanderwatanabe" <alexanderwatanabe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enabled CUDA support option
Date: Tue, 14 Apr 2020 16:12:04 +0000
Message-ID: <85193.rc408260731@nixpkgs.nixlore.dev>
In-Reply-To: <85193.rc407951237@nixpkgs.nixlore.dev>
References: <85193@nixpkgs.nixlore.dev> <85193.rc407951237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85193#discussion_r408260731
X-GitHub-Login: alexanderwatanabe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dlib/default.nix b/pkgs/development/libraries/dlib/default.nix
> @@ -3,6 +3,7 @@
>  
>    # see http://dlib.net/compile.html
>  , avxSupport ? true
> +, cudaSupport ? false

Thank you very much again. I appreciate your time greatly.
