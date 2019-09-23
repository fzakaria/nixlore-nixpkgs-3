From: "romanz" <romanz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add ledger_agent, trezor_agent and keepkey_agent packages
Date: Mon, 23 Sep 2019 20:27:45 +0000
Message-ID: <69153.c534270460@nixpkgs.nixlore.dev>
In-Reply-To: <69153@nixpkgs.nixlore.dev>
References: <69153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69153#issuecomment-534270460
X-GitHub-Login: romanz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc @romanz, would it be possible to publish the latest release to pypi.org as well?

The latest versions of specific agents' packages should be on PyPI, albeit under different versions than the `libagent` package (which contains the common library code).
For example, https://pypi.org/project/trezor-agent/ has 0.10.0 - which is the latest TREZOR agent release (see [agents/trezor/setup.py](https://github.com/romanz/trezor-agent/blob/513b1259c4d7aca5f88cd958edc11828d0712f1b/agents/trezor/setup.py#L6)).

Please let me know if I can fix the versioning to be more consistent and easier to follow :)
