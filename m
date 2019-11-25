From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add systemd analyze test
Date: Mon, 25 Nov 2019 20:55:38 +0000
Message-ID: <74066.c558336077@nixpkgs.nixlore.dev>
In-Reply-To: <74066@nixpkgs.nixlore.dev>
References: <74066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74066#issuecomment-558336077
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>+    with subtest("Install the resulting data"):
>+        machine.copy_from_vm("systemd-analyze", "")
>+        machine.copy_from_vm("systemd-analyze/systemd-analyze.svg", "")
>
>Some files seem to be missing here.

No: I copy The Main Picture to the toplevel, and then the entire set of data as a subdirectory.
