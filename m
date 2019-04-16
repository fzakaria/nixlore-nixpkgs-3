From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VSCode: No such file or directory with User Env
Date: Tue, 16 Apr 2019 20:51:37 +0000
Message-ID: <59725.c483838421@nixpkgs.nixlore.dev>
In-Reply-To: <59725@nixpkgs.nixlore.dev>
References: <59725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59725#issuecomment-483838421
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've ran into this before, and I thought I had fixed it: https://github.com/NixOS/nixpkgs/pull/56885 . This fix didn't actually work it turns out, but the gist of it is correct: you want to set `VSCODE_PATH` to a predetermined value instead of "deducing" it.
