From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add a fake uname implementation to the Linux stdenv (that returns hardcoded values)
Date: Wed, 26 Apr 2017 17:39:49 +0000
Message-ID: <25240.c297486886@nixpkgs.nixlore.dev>
In-Reply-To: <25240@nixpkgs.nixlore.dev>
References: <25240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25240#issuecomment-297486886
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I remember correctly, besides optionally killing the process seccomp BPF filters can only affect the return value of a system call, not any values in userspace memory.
