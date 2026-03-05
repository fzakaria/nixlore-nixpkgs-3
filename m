From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: live kernel patching using kexec
Date: Thu, 05 Mar 2026 10:10:47 +0000
Message-ID: <10726.c4003927189@nixpkgs.nixlore.dev>
In-Reply-To: <10726@nixpkgs.nixlore.dev>
References: <10726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10726#issuecomment-4003927189
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~`kexec --load-live-update` and `kexec --exec-live-update` appear to be the userland bits,~~ with the kernel command line option `liveupdate` controlling whether the feature is active in the first place. It is unclear whether `kho=1` is implied.
