From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: 3.8.0 -> 3.9.0
Date: Sun, 28 Aug 2016 05:31:50 +0000
Message-ID: <18007.c242957329@nixpkgs.nixlore.dev>
In-Reply-To: <18007@nixpkgs.nixlore.dev>
References: <18007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18007#issuecomment-242957329
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The RTTI changes are limited to only lldb.  AFAICT the only reverse dependency in nixpkgs would be coreclr, and that is hardcoded to LLVM 3.6.  The 3.9 lldb itself seems to work, at least you can debug other programs.
