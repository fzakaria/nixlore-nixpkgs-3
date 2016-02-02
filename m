From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: make libLLVM.so instead of many .so files
Date: Tue, 02 Feb 2016 05:04:28 +0000
Message-ID: <12759.c178377969@nixpkgs.nixlore.dev>
In-Reply-To: <12759@nixpkgs.nixlore.dev>
References: <12759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12759#issuecomment-178377969
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Increasing the size by 0.5 GB by default is no good, as e.g. mesa drivers depend on this and they're used by quite a lot of people (all intel for example).
