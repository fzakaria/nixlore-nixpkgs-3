From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: 5.4.15 -> 5.5.0
Date: Tue, 28 Jan 2020 22:33:11 +0000
Message-ID: <78704.c579495632@nixpkgs.nixlore.dev>
In-Reply-To: <78704@nixpkgs.nixlore.dev>
References: <78704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78704#issuecomment-579495632
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I go ahead and drop 5.4.x?

No! 5.4 is an LTS. We keep all LTS until EOL'd.

EDIT: I should even add, we always *init new major kernels*, never "upgrade" new major kernel versions, and we only drop at EOL time.
