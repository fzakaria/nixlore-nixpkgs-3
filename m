From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvm_39 llvm-config changes
Date: Wed, 19 Oct 2016 05:13:17 +0000
Message-ID: <19672.c254712230@nixpkgs.nixlore.dev>
In-Reply-To: <19672@nixpkgs.nixlore.dev>
References: <19672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19672#issuecomment-254712230
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll try to figure out a solution on my end so I can offer a more concrete proposal beyond just disabling the `lib` output. I may be able to use a wrapper around `llvm-config` for scenarios where I want static linking.
