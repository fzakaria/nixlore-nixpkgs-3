From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow: 0.10.0 -> 0.12.0rc0
Date: Tue, 24 Jan 2017 09:29:49 +0000
Message-ID: <20794.c274752419@nixpkgs.nixlore.dev>
In-Reply-To: <20794@nixpkgs.nixlore.dev>
References: <20794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20794#issuecomment-274752419
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see also https://github.com/NixOS/nixpkgs/pull/22061 regarding protobuf and python3. Your version check is a bit more elegant, but my pull requests enables also tests. A combination would be good. I would also move the build expressions into an external file for both protobuf and tensorflow.
