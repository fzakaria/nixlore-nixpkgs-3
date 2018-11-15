From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundler: 1.16.4 -> 1.17.1
Date: Thu, 15 Nov 2018 19:28:48 +0000
Message-ID: <50416.c439161357@nixpkgs.nixlore.dev>
In-Reply-To: <50416@nixpkgs.nixlore.dev>
References: <50416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50416#issuecomment-439161357
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50416&attempt_id=cf4cafc9-1a75-4350-85eb-18126c2b4619)

Attempted: metasploit

Partial log (click to expand)
```
/nix/store/mi86k4f611adirzfpq1r61qvcrx1xrcy-metasploit-framework-4.16.1/share/msf/external/source/exploits/CVE-2009-3867/compile.sh: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/mi86k4f611adirzfpq1r61qvcrx1xrcy-metasploit-framework-4.16.1/share/msf/external/source/exploits/CVE-2009-3869/compile.sh: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/mi86k4f611adirzfpq1r61qvcrx1xrcy-metasploit-framework-4.16.1/share/msf/external/source/msfJavaToolkit/compile.sh: interpreter directive changed from "/bin/bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/mi86k4f611adirzfpq1r61qvcrx1xrcy-metasploit-framework-4.16.1/share/msf/external/source/pxesploit/regeditor/compile.sh: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/mi86k4f611adirzfpq1r61qvcrx1xrcy-metasploit-framework-4.16.1/share/msf/tools/dev/import-dev-keys.sh: interpreter directive changed from "/bin/bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/mi86k4f611adirzfpq1r61qvcrx1xrcy-metasploit-framework-4.16.1/share/msf/tools/dev/sign-dev-keys.sh: interpreter directive changed from "/bin/bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/mi86k4f611adirzfpq1r61qvcrx1xrcy-metasploit-framework-4.16.1/share/msf/tools/dev/update_gem_licenses.sh: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/mi86k4f611adirzfpq1r61qvcrx1xrcy-metasploit-framework-4.16.1/share/msf/tools/exploit/install_msf_apk.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/mi86k4f611adirzfpq1r61qvcrx1xrcy-metasploit-framework-4.16.1/share/msf/tools/modules/profile.sh: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/mi86k4f611adirzfpq1r61qvcrx1xrcy-metasploit-framework-4.16.1
```
