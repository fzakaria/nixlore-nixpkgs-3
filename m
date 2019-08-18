From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initrd: Fixed to include/use modprobe config files
Date: Sun, 18 Aug 2019 12:00:18 +0000
Message-ID: <54891.c522315552@nixpkgs.nixlore.dev>
In-Reply-To: <54891@nixpkgs.nixlore.dev>
References: <54891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54891#issuecomment-522315552
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using it on my systems to load zfs with specific options since I've submitted it.
I've an updated commit that resolve the conflict and I could update this PR if it got interest.

A similar PR is opened in #64737, see https://github.com/NixOS/nixpkgs/pull/64737#issuecomment-511233121 for a comparison of both PRs.
This PR could be merged and let https://github.com/NixOS/nixpkgs/pull/64737#issuecomment-511427670 to be implemented afterwards.
