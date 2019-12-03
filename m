From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: PRETTY_NAME in /etc/os-release uses the release now
Date: Tue, 03 Dec 2019 15:23:29 +0000
Message-ID: <74850.c561216458@nixpkgs.nixlore.dev>
In-Reply-To: <74850@nixpkgs.nixlore.dev>
References: <74850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74850#issuecomment-561216458
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse they seem to include the whole file, so it would just be different content.

you could start it with strace to see which system call they use to get it. maybe you could add lsb_release to the dependencies to get a cleaner output?
