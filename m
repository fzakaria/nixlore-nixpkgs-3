From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualbox kernel drivers broken on latest master with latest kernel
Date: Sun, 19 Apr 2020 13:33:30 +0000
Message-ID: <84586.c616135869@nixpkgs.nixlore.dev>
In-Reply-To: <84586@nixpkgs.nixlore.dev>
References: <84586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84586#issuecomment-616135869
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Virtualbox 6.1.6 was released last week, which fixes the Linux 5.6 issues. I opened a PR with a fix for `master`, which needs to be merged into #82693 to fix #84768.
