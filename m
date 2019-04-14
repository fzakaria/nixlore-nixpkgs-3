From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protobuf: 3.6 -> 3.7
Date: Sun, 14 Apr 2019 11:24:35 +0000
Message-ID: <57181.c482952219@nixpkgs.nixlore.dev>
In-Reply-To: <57181@nixpkgs.nixlore.dev>
References: <57181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57181#issuecomment-482952219
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now we can also build `python3.pkgs.protobuf.override { protobuf = protobuf3_5; }`.
