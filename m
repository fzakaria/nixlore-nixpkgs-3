From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ansible: version bump for 2.6/2.7 and current 2.8
Date: Fri, 04 Oct 2019 05:57:01 +0000
Message-ID: <70326.r297274781@nixpkgs.nixlore.dev>
In-Reply-To: <70326@nixpkgs.nixlore.dev>
References: <70326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70326#pullrequestreview-297274781
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
ansible* executables seem to work and are wrapped properly

```
[17 built, 5 copied (25.6 MiB), 5.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/70326
13 package were build:
ansible ansible-lint ansible_2_6 ansible_2_7 kargo python27Packages.ansible python27Packages.ansible-kernel python27Packages.ansible-lint python27Packages.ansible-runner python27Packages.pytest-ansible python37Packages.ansible-kernel python37Packages.ansible-runner python37Packages.pytest-ansible
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
