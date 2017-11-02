From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.1.26 -> 5.2.0
Date: Thu, 02 Nov 2017 05:00:18 +0000
Message-ID: <31037.c341318115@nixpkgs.nixlore.dev>
In-Reply-To: <31037@nixpkgs.nixlore.dev>
References: <31037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31037#issuecomment-341318115
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I need to look at the QT thing first, otherwise I could build but not try them out...

I'm guessing this is the recurring issue with Qt applications not installed in the global environment - doesn't it work if you install it there?
