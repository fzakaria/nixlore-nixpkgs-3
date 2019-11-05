From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ansible: 2.8.4 -> 2.9.2
Date: Tue, 05 Nov 2019 23:41:17 +0000
Message-ID: <72844.c550073932@nixpkgs.nixlore.dev>
In-Reply-To: <72844@nixpkgs.nixlore.dev>
References: <72844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72844#issuecomment-550073932
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah still [we define](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/admin/ansible/default.nix#L6):
```nim
  ansible_2_8 = with python3Packages; toPythonApplication ansible;
```

So this bump would actually bump `ansible_2_8` to 2.9.0
