From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang 3.8 retains runtime reference on the python that built it
Date: Sun, 21 Aug 2016 18:43:40 +0000
Message-ID: <17789.c241274137@nixpkgs.nixlore.dev>
In-Reply-To: <17789@nixpkgs.nixlore.dev>
References: <17789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17789#issuecomment-241274137
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Putting them in a separate output sounds good to me!  I mostly don't want to have to rebuild clang or something just to get a tiny python script for my development use hehe.  Separate output works nicely :+1:
