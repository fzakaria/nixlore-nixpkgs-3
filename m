From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clean up branches
Date: Mon, 12 Mar 2018 11:37:36 +0000
Message-ID: <36755.c372280926@nixpkgs.nixlore.dev>
In-Reply-To: <36755@nixpkgs.nixlore.dev>
References: <36755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36755#issuecomment-372280926
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strong :-1:. Branches should not get removed unless they have been merged (or unless they were pushed by accident). The whole point of version management is to keep track of history. When we start deleting unmerged branches, we lose history forever.

We had this discussion before btw: https://github.com/NixOS/nixpkgs/issues/12288
