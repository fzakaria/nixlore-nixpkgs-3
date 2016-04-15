From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix CMake w. multiple outputs
Date: Fri, 15 Apr 2016 19:52:45 +0000
Message-ID: <14668.c210616507@nixpkgs.nixlore.dev>
In-Reply-To: <14668@nixpkgs.nixlore.dev>
References: <14668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14668#issuecomment-210616507
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat: BTW this fixes some of the cmake linking problems which were avoided with `buildInputs = [ (stdenv.cc.libc.out or null) ];` or such. I removed some of those instances (https://github.com/NixOS/nixpkgs/commit/b4f97aeae8314052c109cfeff6539f3a44ef0953 and its parent commits), but I might have missed some.
