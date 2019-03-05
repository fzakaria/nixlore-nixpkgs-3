From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures: 19.03 edition
Date: Tue, 05 Mar 2019 01:21:51 +0000
Message-ID: <56826.c469495710@nixpkgs.nixlore.dev>
In-Reply-To: <56826@nixpkgs.nixlore.dev>
References: <56826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56826#issuecomment-469495710
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pythonPackages.thumbor` is broken as it's incompatible with `numpy` 1.16, however [there's an upstream fix](https://github.com/thumbor/thumbor/pull/1171).

It's transitively broken on master, I'm currently lookingi nto the build issues.
