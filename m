From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitAndTools.git-interactive-rebase-tool: remove patch
Date: Mon, 03 Feb 2020 02:56:15 +0000
Message-ID: <79138.c581216515@nixpkgs.nixlore.dev>
In-Reply-To: <79138@nixpkgs.nixlore.dev>
References: <79138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79138#issuecomment-581216515
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Could you clarify what the `libiconv`, `Security` thing does?

sure, libiconv is an Apple fork of [gnu's libiconv](https://www.gnu.org/software/libiconv/) and provides `iconv()` implementation for character set conversion.  [Security](https://developer.apple.com/documentation/security) is the darwin API for securing data. IIUC both are required by the libgit2 crate on darwin
