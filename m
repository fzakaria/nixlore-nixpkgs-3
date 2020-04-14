From: "alexanderwatanabe" <alexanderwatanabe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enabled CUDA support option
Date: Tue, 14 Apr 2020 10:09:37 +0000
Message-ID: <85193.rc408021372@nixpkgs.nixlore.dev>
In-Reply-To: <85193.rc407951237@nixpkgs.nixlore.dev>
References: <85193@nixpkgs.nixlore.dev> <85193.rc407951237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85193#discussion_r408021372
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

Thank you, you cleared things up for me. Sorry for not understanding the process before using your time.
In case it was not clear, I am new to both OSS contributing as well as nix/nixpkgs/nixos, so I appreciate your feedback and direction.

Can we reject this PR and refile under the appropriate branch, or is there some other mechanism to move it to the appropriate place?

One small touch of confusion: it's not 100% clear to me under what scenarios I should PR against release-20.03 vs. master (given your wording, is it safe to assume I can just file against master until I know of a reason to use release-20.03?)
