From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_4: 4.0.0 -> 4.0.1
Date: Wed, 28 Jun 2017 12:43:01 +0000
Message-ID: <26905.c311648300@nixpkgs.nixlore.dev>
In-Reply-To: <26905@nixpkgs.nixlore.dev>
References: <26905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26905#issuecomment-311648300
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, don't currently have the resources to complete the nox-review myself in a timely manner, sorry :).

And the release is finalized but indeed no official announcement yet.

The release docs are here: http://releases.llvm.org/4.0.1/docs/ReleaseNotes.html
although it doesn't mention anything about what's fixed in the point release (indeed it refers to itself as "4.0.0"), but release management is hard.

As for determining what's changed I think the best to be done is bouncing through the commits on the release branches, for example [LLVM 4.0 commits](https://github.com/llvm-mirror/llvm/commits/release_40), but we'll see once the release is mentioned on the ML/website :).
