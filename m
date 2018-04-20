From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cli-visualizer: 1.6 -> 1.7
Date: Fri, 20 Apr 2018 22:50:08 +0000
Message-ID: <39256.c383241873@nixpkgs.nixlore.dev>
In-Reply-To: <39256@nixpkgs.nixlore.dev>
References: <39256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39256#issuecomment-383241873
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I forgot to include/test-in-the-same-way with 18.03.  Doing similar for the `release-18.03` branch, as below, works for me:

```console
$ nix run -I np=https://github.com/NixOS/nixpkgs/archive/release-18.03.tar.gz np.cli-visualizer  -c vis
~~crazy colors~~
```

I don't mean to hijack your PR, so if you (with these commands) aren't seeing the same behavior I'll go investigate and file an issue or w/e as appropriate.
