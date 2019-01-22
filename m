From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htop: cleanup patchShebangs
Date: Tue, 22 Jan 2019 10:54:39 +0000
Message-ID: <54455.c456357120@nixpkgs.nixlore.dev>
In-Reply-To: <54455@nixpkgs.nixlore.dev>
References: <54455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54455#issuecomment-456357120
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/bin/sh` is ok, `/usr/bin/env` is not available.
