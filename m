From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] pythonPackages.bcc-python: init at 0.5
Date: Tue, 29 May 2018 19:41:39 +0000
Message-ID: <41196.c392917249@nixpkgs.nixlore.dev>
In-Reply-To: <41196@nixpkgs.nixlore.dev>
References: <41196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41196#issuecomment-392917249
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We cannot easily import bcc into pythonPackages. It strongly depend on the kernel version/header that is used as it compiles at runtime bpf code that is executed in the kernel.

How is that any different for `buildPythonPackage` than for `buildPythonApplication`?
