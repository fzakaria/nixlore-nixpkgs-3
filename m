From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Do not kill udev during boot
Date: Wed, 09 May 2018 17:22:40 +0000
Message-ID: <40230.c387812750@nixpkgs.nixlore.dev>
In-Reply-To: <40230@nixpkgs.nixlore.dev>
References: <40230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40230#issuecomment-387812750
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good.

FWIW the original problem is probably related to udev having the block device open for probing filesystems on it (like described at https://groups.google.com/forum/#!topic/scylladb-dev/u87yHgo3ylU).
