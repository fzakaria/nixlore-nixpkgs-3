From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "mass-replace deprecated usage of find -perm (Fixes #9044)"
Date: Wed, 02 Sep 2015 14:14:46 +0000
Message-ID: <9603.c137095884@nixpkgs.nixlore.dev>
In-Reply-To: <9603@nixpkgs.nixlore.dev>
References: <9603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9603#issuecomment-137095884
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat what version of findutils is cygwin using ? I'm surprised `-perm +` is not supported since it's part of POSIX while `-perm /` is not.
