From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_38: update hashes and fix on darwin
Date: Sat, 07 May 2016 15:16:36 +0000
Message-ID: <15252.c217643614@nixpkgs.nixlore.dev>
In-Reply-To: <15252@nixpkgs.nixlore.dev>
References: <15252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15252#issuecomment-217643614
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did it this way because it seems to only be a problem for 3.8. Would putting a self version check guarding that patch in the generic `llvm.nix` be better?
