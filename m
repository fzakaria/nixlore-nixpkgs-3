From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_5_2, linux_5_3: fixing nondeterminism
Date: Sat, 05 Oct 2019 07:40:50 +0000
Message-ID: <69222.c538626421@nixpkgs.nixlore.dev>
In-Reply-To: <69222@nixpkgs.nixlore.dev>
References: <69222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69222#issuecomment-538626421
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92: A slightly modified version of the patch has been accepted into the kbuild maintainer's fork. It was  modified to include an update to the reproducible builds doc (and a typo fix). 

See https://git.kernel.org/pub/scm/linux/kernel/git/masahiroy/linux-kbuild.git/commit/?h=fixes&id=2cc99c9cdc8fde5e92e34f9655829449cebd3e00

I pulled the updated patch into this PR but commented out the documentation hunk.
