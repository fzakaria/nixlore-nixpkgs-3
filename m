From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] pythonPackages.bcc-python: init at 0.5
Date: Tue, 29 May 2018 19:22:52 +0000
Message-ID: <41196.c392909792@nixpkgs.nixlore.dev>
In-Reply-To: <41196@nixpkgs.nixlore.dev>
References: <41196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41196#issuecomment-392909792
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose `toPythonModule` can be used for `withPackages`. We cannot easily import bcc into pythonPackages. It strongly depend on the kernel version/header that is used as it compiles at runtime bpf code that is executed in the kernel.
