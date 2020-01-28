From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: 5.4.15 -> 5.5.0
Date: Tue, 28 Jan 2020 22:04:21 +0000
Message-ID: <78704.c579479963@nixpkgs.nixlore.dev>
In-Reply-To: <78704@nixpkgs.nixlore.dev>
References: <78704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78704#issuecomment-579479963
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into few failures, so far they're the same issue manifesting in various kernel-source-based-utilities like `perf`.   Here are fixes I've put together so far, FWIW:

* perf: dda91929e7dccdf860951496ac9513e273d2c0b9
* bpftrace: 624726783c7ce930cff0744f1404e801e84e43d7
...
