From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rootfs tarball
Date: Thu, 13 Oct 2016 18:26:59 +0000
Message-ID: <19522.c253597276@nixpkgs.nixlore.dev>
In-Reply-To: <19522@nixpkgs.nixlore.dev>
References: <19522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19522#issuecomment-253597276
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ISO creation doesn't use an intermediate tarball. It's built from the system closure (`config.system.build.toplevel`) directly.
