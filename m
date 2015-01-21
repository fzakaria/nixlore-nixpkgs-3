From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibcLocales: cleaner environment handling
Date: Wed, 21 Jan 2015 17:43:49 +0000
Message-ID: <4320.c70884764@nixpkgs.nixlore.dev>
In-Reply-To: <4320@nixpkgs.nixlore.dev>
References: <4320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4320#issuecomment-70884764
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder how you plan to get locales in darwin libc (in future). If such things should be handled purely, i.e. compiling them from Apple-provided sources, then we might better have a general libcLocales or something. Of course, using system-provided libc and locales might be easiest...
