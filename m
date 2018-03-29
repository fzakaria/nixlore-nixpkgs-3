From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nix-env_-qas_fails_with_"error:_attribute_=E2=80=98glibc?= =?utf-8?q?=E2=80=99_missing"?=
Date: Thu, 29 Mar 2018 06:14:43 +0000
Message-ID: <36848.c377133059@nixpkgs.nixlore.dev>
In-Reply-To: <36848@nixpkgs.nixlore.dev>
References: <36848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36848#issuecomment-377133059
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably have allowBroken set to true? This might be fixable but I think that these kind of evaluation errors are fairly common.
