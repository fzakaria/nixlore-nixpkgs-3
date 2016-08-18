From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Keep trying root import until it works
Date: Thu, 18 Aug 2016 15:29:20 +0000
Message-ID: <16901.c240760578@nixpkgs.nixlore.dev>
In-Reply-To: <16901@nixpkgs.nixlore.dev>
References: <16901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16901#issuecomment-240760578
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merged with an additional minor fix, so that it also prints the output of the `zpool` command (if any) when it succeeds. Thanks!
