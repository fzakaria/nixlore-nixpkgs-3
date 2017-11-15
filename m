From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nss lookups on many non-NixOS distros broken after glibc upgrade (whoami: "cannot find name for user ID", openssh (ssh): "no user exists for uid", emacs: "user has no home directory")
Date: Wed, 15 Nov 2017 15:44:05 +0000
Message-ID: <31700.c344632941@nixpkgs.nixlore.dev>
In-Reply-To: <31700@nixpkgs.nixlore.dev>
References: <31700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31700#issuecomment-344632941
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup.

Though, now you somehow need to run autoconf on that during bootstrapping...
