From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stdenv size regression
Date: Tue, 07 Jan 2014 18:57:02 +0000
Message-ID: <1469.c31767179@nixpkgs.nixlore.dev>
In-Reply-To: <1469@nixpkgs.nixlore.dev>
References: <1469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1469#issuecomment-31767179
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy: my point (with $PATH) was to make it overridable by wrappers without rebuilding (and thus breaking the cycle, as e.g. such bash might use zlib in that case). In this particular case, I don't think we need `zmore` and similar while bootstrapping at all...
