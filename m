From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.libarcus: use pkgs.protobuf as input
Date: Sun, 03 Mar 2019 04:13:08 +0000
Message-ID: <56696.c468986554@nixpkgs.nixlore.dev>
In-Reply-To: <56696@nixpkgs.nixlore.dev>
References: <56696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56696#issuecomment-468986554
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually this failure is not fixed with pkgs.protobuf in propagatedNativeBuildInputs -- different root cause from the python3Packages.trezor problem. I'll file a separate PR.
