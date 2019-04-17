From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] gcc: put target-specific libs in lib output
Date: Wed, 17 Apr 2019 20:08:57 +0000
Message-ID: <58606.c484241915@nixpkgs.nixlore.dev>
In-Reply-To: <58606@nixpkgs.nixlore.dev>
References: <58606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58606#issuecomment-484241915
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@illegalprime can you rebase this PR on top of #59787 now that it's merged and check that it fixes the libgcc / libc++ problem? Your issue with headers should be gone.
