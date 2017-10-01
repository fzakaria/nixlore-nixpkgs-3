From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoinarmory: build correctly from source, using *our* libs
Date: Sun, 01 Oct 2017 21:18:53 +0000
Message-ID: <29977.c333407527@nixpkgs.nixlore.dev>
In-Reply-To: <29977@nixpkgs.nixlore.dev>
References: <29977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29977#issuecomment-333407527
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirmed this fixes the build issues. Looks good, except that `git log -p` shows a lot of stray/trailing whitespace that could be cleaned and the version bump should be separated into its own commit.

Thanks a lot for this. Fixing obnoxious codebases like this one is a real chore, so I appreciate your effort.
