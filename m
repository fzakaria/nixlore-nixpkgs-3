From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qiskit: 0.5.4 -> 0.5.5
Date: Tue, 03 Jul 2018 10:02:37 +0000
Message-ID: <42901.c402088660@nixpkgs.nixlore.dev>
In-Reply-To: <42901@nixpkgs.nixlore.dev>
References: <42901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42901#issuecomment-402088660
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42901&attempt_id=a3e28704-89ec-442c-8706-19c9f6288a0c)

The following builds were skipped because they don't evaluate on x86_64-darwin: qiskit

Partial log (click to expand)
```
Cannot nix-instantiate `qiskit' because:
[31;1merror:[0m attribute 'qiskit' in selection path 'qiskit' not found

```
