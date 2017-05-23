From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_34.llvm: fix output of llvm-config
Date: Tue, 23 May 2017 16:46:47 +0000
Message-ID: <26024.c303462794@nixpkgs.nixlore.dev>
In-Reply-To: <26024@nixpkgs.nixlore.dev>
References: <26024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26024#issuecomment-303462794
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, I assume you noticed the discussion about the way of many so-files not being considered among recommended configs by upstream.  We sticked with that mainly because it took them time to upstream the single-dynamic-library way.
