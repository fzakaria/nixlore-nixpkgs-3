From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvm_39 llvm-config changes
Date: Wed, 19 Oct 2016 20:59:29 +0000
Message-ID: <19672.c254939044@nixpkgs.nixlore.dev>
In-Reply-To: <19672@nixpkgs.nixlore.dev>
References: <19672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19672#issuecomment-254939044
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but I think you could fairly say it's not your problem. `llvm-config --ldflags`, before this change, was enough for a build script that wanted to pull in specific static libraries. So it's a case of doing the wrong thing no longer working.
