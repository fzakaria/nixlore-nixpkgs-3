From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tensorflow: fix build with CUDA
Date: Tue, 01 Oct 2019 21:49:16 +0000
Message-ID: <69509.c537247386@nixpkgs.nixlore.dev>
In-Reply-To: <69509@nixpkgs.nixlore.dev>
References: <69509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69509#issuecomment-537247386
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found true reason of checksum change to be yet another Bazel quirk, fixed in 280f17c893f28ddc39a7e4cbe71e32c2ffb96029.
