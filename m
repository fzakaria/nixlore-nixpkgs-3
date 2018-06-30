From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atom, atom-beta: fixed #42730
Date: Sat, 30 Jun 2018 12:03:35 +0000
Message-ID: <42769.c401536844@nixpkgs.nixlore.dev>
In-Reply-To: <42769@nixpkgs.nixlore.dev>
References: <42769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42769#issuecomment-401536844
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assuming you have already cloned the nixpkgs repo:

```sh
git remote add synthetica https://github.com/Synthetica9/nixpkgs
git fetch synthetica
git checkout synthetica/atom-fix-42730
nix-build . -A atom -A atom-beta 
```

hmu if you need any more help
