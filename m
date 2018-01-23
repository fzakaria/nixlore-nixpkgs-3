From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc fails to build on release-17.09
Date: Tue, 23 Jan 2018 21:57:16 +0000
Message-ID: <34189.c359944756@nixpkgs.nixlore.dev>
In-Reply-To: <34189@nixpkgs.nixlore.dev>
References: <34189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34189#issuecomment-359944756
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, one more stack-related patch's got backported to the glibc branch we're using, so it might be that: https://sourceware.org/git/?p=glibc.git;a=commit;h=dcc03e708179
