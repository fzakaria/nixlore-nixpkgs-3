From: "imuli" <imuli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mudlet package: Unknown module(s) in QT: uitools multimedia
Date: Sun, 31 Mar 2019 14:51:37 +0000
Message-ID: <37324.c478348642@nixpkgs.nixlore.dev>
In-Reply-To: <37324@nixpkgs.nixlore.dev>
References: <37324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37324#issuecomment-478348642
X-GitHub-Login: imuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `qttools` and `qtmultimedia` to `buildInputs` (and the arguments) should fix that.
