From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atom: 1.21.2->1.22.0; 1.22.0-beta1->1.23.0-beta0
Date: Tue, 14 Nov 2017 12:10:19 +0000
Message-ID: <31649.c344240013@nixpkgs.nixlore.dev>
In-Reply-To: <31649@nixpkgs.nixlore.dev>
References: <31649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31649#issuecomment-344240013
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ git clone git@github.com:fusion809/nixpkgs
$ git checkout patch-3
$ git rebase -i HEAD~2 # opens an editor
```

- replace `pick` with `reword` in front of each commit line; save & close your editor
- Now git will start for both commits your editor with the title and gives you the opportunity to edit message
- since you have changed history, you need to use the `--force` flag when pushing changes:

```console
git push --force origin patch-3
```
