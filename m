From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update tensorflow (1.15.1) to work with glibc 2.3 and bazel_1
Date: Tue, 25 Feb 2020 16:22:25 +0000
Message-ID: <81035.c590952066@nixpkgs.nixlore.dev>
In-Reply-To: <81035@nixpkgs.nixlore.dev>
References: <81035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81035#issuecomment-590952066
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir, for some reason the SHA doesn't mismatch when I try to build without CUDA. I had to update it after the glibc patch though. Edit: Fixed
