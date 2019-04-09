From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Static proot, wafHook cross compilation
Date: Tue, 09 Apr 2019 14:50:37 +0000
Message-ID: <58504.c481285102@nixpkgs.nixlore.dev>
In-Reply-To: <58504@nixpkgs.nixlore.dev>
References: <58504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58504#issuecomment-481285102
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. I think it should be `wafConfigureFlags`, `wafBuildFlags` and `wafInstallFlags` for each phase. Since `wafHook` is relatively new and it is not a part of any released nixpkgs yet, I think it's okay to break some backward compatibility to make things right.
