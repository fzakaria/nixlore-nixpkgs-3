From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Behavior of broken Sage package is confusing.
Date: Sat, 16 Feb 2019 22:47:36 +0000
Message-ID: <55648.c464395686@nixpkgs.nixlore.dev>
In-Reply-To: <55648@nixpkgs.nixlore.dev>
References: <55648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55648#issuecomment-464395686
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chromium has to be built by someone but no one has to run these tests. I was hoping there would be a way to disable the long running tests of sage to keep the time reasonable. If not, let’s not make hydra run them either, because we don’t have unlimited computing power. How about putting them in passthru.tests and just have developers run them? This would avoid having to rebuild on every change.
