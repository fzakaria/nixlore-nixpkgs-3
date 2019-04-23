From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update prl-tools to new version on NixOS
Date: Tue, 23 Apr 2019 08:08:26 +0000
Message-ID: <60077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60077
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Now, version of prl-tools in nixpkgs cannot work in kernel 4.19.

I try to make a pr on prl-tools(#59817), but it failed.  Some binary files  use `/usr/bin/<sth>` in their code, I have no idea to fix them.

### Steps to reproduce

see: #59817

## Technical details

prl-tools __log__: [gist](https://gist.github.com/Vonfry/58098e51ac7d888d2335cd307ea0d3b4)

Some of them can be used, but some not.

For example, prlcc is one which cannot be run. prlcp is the one which can bu run.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60077
