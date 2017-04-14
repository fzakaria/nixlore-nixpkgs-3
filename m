From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Accept strings with Nix paths as proper shells
Date: Fri, 14 Apr 2017 13:15:22 +0000
Message-ID: <24786.c294151716@nixpkgs.nixlore.dev>
In-Reply-To: <24786@nixpkgs.nixlore.dev>
References: <24786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24786#issuecomment-294151716
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do we agree that shellPackage.check shouldn't throw?

Yes the `check` fucntion should in not throw, because we have other mechanism to report proper error messages on type failures.
