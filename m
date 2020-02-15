From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kallisto: 0.46.1 -> 0.46.2
Date: Sat, 15 Feb 2020 21:41:09 +0000
Message-ID: <80122.c586643942@nixpkgs.nixlore.dev>
In-Reply-To: <80122@nixpkgs.nixlore.dev>
References: <80122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80122#issuecomment-586643942
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To keep HDF5 support, this new version requires `-DUSE_HDF5=ON`, so I added that.

> For this release HDF5 is not a required dependency for running kallisto bus for single cell RNA-seq analysis. It is still required for compatibility with sleuth and other downstream tools. By default kallisto will not be built with HDF5 support
