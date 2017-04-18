From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Tue, 18 Apr 2017 17:56:14 +0000
Message-ID: <24986.c294928829@nixpkgs.nixlore.dev>
In-Reply-To: <24986@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#issuecomment-294928829
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I'll take another look. I guess I was incorrect when I thought the python specific functions were just for pip packages.

---

Another thing, when following the manual it says in [the quick start section](https://nixos.org/nixpkgs/manual/#chap-quick-start)

> To test whether the package builds, run the following command from the root of the nixpkgs source tree: `$ nix-build -A libfoo`

When trying that on NixOS after cloning the repo I get 

> error: getting status of ‘/home/john/Workspace/Packaging/NixOS/nixpkgs/pkgs/onboard’: No such file or directory

and I have to run it from the package's directory to get it to work. What am I doing wrong?
