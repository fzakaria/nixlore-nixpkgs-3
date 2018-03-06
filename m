From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: busybox in bootstrap-tools doesn't work in WSL
Date: Tue, 06 Mar 2018 17:59:22 +0000
Message-ID: <24954.c370871154@nixpkgs.nixlore.dev>
In-Reply-To: <24954@nixpkgs.nixlore.dev>
References: <24954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24954#issuecomment-370871154
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Partially to avoid this issue, musl bootstrap uses a 64bit busybox.  Here's the latest info:

https://github.com/NixOS/nixpkgs/pull/36384/files#diff-e5cfbf7cb5224d730a5ce732c0850a0dR3

If you try it, please let us/me know if it works for you!
