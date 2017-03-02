From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SML/NJ does not compile on Mac
Date: Thu, 02 Mar 2017 07:07:00 +0000
Message-ID: <16018.c283574273@nixpkgs.nixlore.dev>
In-Reply-To: <16018@nixpkgs.nixlore.dev>
References: <16018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16018#issuecomment-283574273
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be the same issue as what I found in #8849 . It is basically what @acowley describes. I made some progress in restoring i386 symbols in the other ticket, but haven't completed it.
