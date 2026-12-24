From: "vncsb" <vncsb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netexec: fix broken ldap protocol
Date: Thu, 24 Dec 2026 03:44:07 +0000
Message-ID: <561993.r6490524695@nixpkgs.nixlore.dev>
In-Reply-To: <561993@nixpkgs.nixlore.dev>
References: <561993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561993#pullrequestreview-6490524695
X-GitHub-Login: vncsb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 561993`
Commit: `2a65409fa3e630f4779abd8e3b68aa83b9cf8eb5`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- netexec

Also tested on a target that gave me the error described in the PR and now it works
```console
[nix-shell:~/.cache/nixpkgs-review/pr-561993-3]$ nxc ldap 172.16.5.149
LDAP        172.16.5.149    389    DC01             [*] Windows Server 2022 Build 20348 (name:DC01) (domain:atlantis.hc) (signing:None) (channel binding:Never)
```

Reviewed-by: vncsb <vncsb@users.noreply.github.com>
