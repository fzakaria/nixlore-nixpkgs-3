From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tensorflow: 1.3.1 -> 1.4.1
Date: Tue, 27 Feb 2018 22:09:44 +0000
Message-ID: <34420.c369044552@nixpkgs.nixlore.dev>
In-Reply-To: <34420@nixpkgs.nixlore.dev>
References: <34420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34420#issuecomment-369044552
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wanted to mention: building from source prevents the use of TF on Darwin until #30590 / #32080 are fixed.
