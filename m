From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ultralytics: 8.4.51 -> 8.4.271
Date: Fri, 01 Jan 2027 01:15:13 +0000
Message-ID: <609992.c8269878904@nixpkgs.nixlore.dev>
In-Reply-To: <609992@nixpkgs.nixlore.dev>
References: <609992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609992#issuecomment-8269878904
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On NixOS, against current `master`, this triggers an `onnxruntime` rebuild due to the recent `onnx` update. Some tests are timing out for me locally so it might cause a failure on `nixpkgs-review`, but when I try to build it at the current commit (which is based just before the `onnx` update), I get `onnxruntime` from the cache and then all builds pass.
