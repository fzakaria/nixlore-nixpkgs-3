From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: Remove obsolete Protocol options
Date: Sun, 07 Apr 2019 23:44:15 +0000
Message-ID: <59136.c480643251@nixpkgs.nixlore.dev>
In-Reply-To: <59136@nixpkgs.nixlore.dev>
References: <59136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59136#issuecomment-480643251
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Question somewhat related to this PR: does someone take responsibility for keeping up to date with the latest security standards for this module? What is considered best practice for kexAlgorithms, etc... is an ever moving target. From the git history it looks like this module is updated whenever someone notices an issue, as opposed to someone keeping on top of it.

I'll also mention the Qualys scanner we utilize at work scanned a bunch of the NixOS 18.09 severs and had no issues with ssh configuration, so currently we are up to date with industry recommendations... but I'd like to make sure we stay that way.
