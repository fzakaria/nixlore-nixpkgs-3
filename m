From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.tensorflow is broken.
Date: Tue, 29 May 2018 07:47:46 +0000
Message-ID: <41163.c392684146@nixpkgs.nixlore.dev>
In-Reply-To: <41163@nixpkgs.nixlore.dev>
References: <41163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41163#issuecomment-392684146
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems related to #40211. Most certainly some sort of incompatibility between bazel and tensorflow versions.

Unfortunately, I understand nothing about bazel. A possible workaround would be to use the binary (wheel-based) build which was phased out some months ago.
