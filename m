From: "zz0-0" <zz0-0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepseek-harness: 0.3.0-rc.4 -> 0.4.0-rc.1
Date: Fri, 01 Jan 2027 23:46:09 +0000
Message-ID: <607731.c8293892984@nixpkgs.nixlore.dev>
In-Reply-To: <607731@nixpkgs.nixlore.dev>
References: <607731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607731#issuecomment-8293892984
X-GitHub-Login: zz0-0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review. Since #610180 already carries the 0.4.1-alpha.2 update together with the build-script and NixOS runtime fixes raised here, I'm closing this PR as superseded by #610180. I also tested #610180's package recipe locally on x86_64-linux: deepseek-harness 0.4.1-alpha.2 builds successfully, and its passthru.tests (version, headless, workspace, hmr, native, web-boot) all pass.
