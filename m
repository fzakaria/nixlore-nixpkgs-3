From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palp: correct metadata for repology
Date: Tue, 07 Apr 2020 22:50:06 +0000
Message-ID: <84666.c610658057@nixpkgs.nixlore.dev>
In-Reply-To: <84666@nixpkgs.nixlore.dev>
References: <84666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84666#issuecomment-610658057
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you want to reproduce, I found the command to create the packages.json:
```
nix-env -f . -I nixpkgs=$PWD -qa --json > packages.json
```
