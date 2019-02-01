From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm7: replace patch with official upstream commit
Date: Fri, 01 Feb 2019 10:13:59 +0000
Message-ID: <54998.c459673363@nixpkgs.nixlore.dev>
In-Reply-To: <54998@nixpkgs.nixlore.dev>
References: <54998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54998#issuecomment-459673363
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rustc depends on llvm-7, so the breakage is pretty big. In particular the unstable job won't pass due to inkscape depending on rustc.
