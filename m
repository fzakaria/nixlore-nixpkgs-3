From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlantis: 0.11.1 -> 0.12.0
Date: Sat, 02 May 2020 10:57:05 +0000
Message-ID: <86511.c622935119@nixpkgs.nixlore.dev>
In-Reply-To: <86511@nixpkgs.nixlore.dev>
References: <86511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86511#issuecomment-622935119
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh
$ /nix/store/pacx0l3sibn7cv8lk75drkbxf27iz7fw-atlantis-0.12.0/bin/atlantis help
Terraform Pull Request Automation

Usage:
  atlantis [command]

Available Commands:
  help        Help about any command
  server      Start the atlantis server
  testdrive   Start a guided tour of Atlantis
  version     Print the current Atlantis version

Flags:
  -h, --help   help for atlantis

Use "atlantis [command] --help" for more information about a command.
```

binary is present and runs

```sh
$ tree /nix/store/pacx0l3sibn7cv8lk75drkbxf27iz7fw-atlantis-0.12.0/
/nix/store/pacx0l3sibn7cv8lk75drkbxf27iz7fw-atlantis-0.12.0/
└── bin
    └── atlantis
```

Amount of files is what is expected (only the binary under `bin`)
