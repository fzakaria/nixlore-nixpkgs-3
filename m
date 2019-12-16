From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.pdfminer: 20181108 -> 20191020
Date: Mon, 16 Dec 2019 06:33:03 +0000
Message-ID: <75725.r332360858@nixpkgs.nixlore.dev>
In-Reply-To: <75725@nixpkgs.nixlore.dev>
References: <75725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75725#pullrequestreview-332360858
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

```
[84 built (13 failed), 781 copied (2823.6 MiB), 926.4 MiB DL]
error: build of '/nix/store/qq5pvpfhyxag0fnr15vr92ymqyx3dnym-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/75725
5 package are marked as broken and were skipped:
invoice2data python27Packages.baselines python37Packages.pyro-ppl python38Packages.pyro-ppl tahoe-lafs

12 package failed to build:
nrfutil python27Packages.magic-wormhole python27Packages.weboob python37Packages.baselines python37Packages.mesa python37Packages.starfish python37Packages.toggl-cli python38Packages.baselines python38Packages.salmon-mail python38Packages.spacy python38Packages.textacy python38Packages.toggl-cli

68 package were built:
apache-airflow backblaze-b2 conan deja-dup duplicity duply evdevremapkeys gmailieer gnome-keysign keepkey_agent kmymoney ledger_agent luigi magic-wormhole ocrmypdf papis python27Packages.papermill python27Packages.pdfminer python27Packages.pdfx python27Packages.proglog python27Packages.thinc python27Packages.tqdm python37Packages.accupy python37Packages.ansible-kernel python37Packages.ansible-runner python37Packages.libagent python37Packages.moviepy python37Packages.papermill python37Packages.parfive python37Packages.pdfminer python37Packages.pdfx python37Packages.perfplot python37Packages.pikepdf python37Packages.proglog python37Packages.pymc3 python37Packages.python-daemon python37Packages.salmon-mail python37Packages.spacy python37Packages.sunpy python37Packages.textacy python37Packages.thinc python37Packages.tqdm trezor_agent python37Packages.twine python37Packages.weboob python38Packages.accupy python38Packages.ansible-kernel python38Packages.ansible-runner python38Packages.keepkey_agent python38Packages.ledger_agent python38Packages.libagent python38Packages.magic-wormhole python38Packages.moviepy python38Packages.papermill python38Packages.papis python38Packages.parfive python38Packages.pdfminer python38Packages.pdfx python38Packages.perfplot python38Packages.pikepdf python38Packages.proglog python38Packages.python-daemon python38Packages.thinc python38Packages.tqdm python38Packages.trezor_agent python38Packages.twine python38Packages.weboob tinyprog
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
