From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf: apply patch for python 3.7 only when building with it
Date: Mon, 10 Dec 2018 03:34:16 +0000
Message-ID: <51808.c445655765@nixpkgs.nixlore.dev>
In-Reply-To: <51808@nixpkgs.nixlore.dev>
References: <51808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51808#issuecomment-445655765
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #51809 for a package this fixes. Since the patch won't apply with python 3.6, changing to python 3.6 is not enough to fix caffe2.
