From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: exfat-nofuse: does not build on aarch64
Date: Tue, 14 Nov 2017 10:56:47 +0000
Message-ID: <31595.c344222098@nixpkgs.nixlore.dev>
In-Reply-To: <31595@nixpkgs.nixlore.dev>
References: <31595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31595#issuecomment-344222098
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a packaging bug such that all external kernel modules fail to build on aarch64, but then there's also one presumably upstream bug that I don't know how to fix.
