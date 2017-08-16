From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `optipng`: Segmentation Fault in master
Date: Wed, 16 Aug 2017 08:26:48 +0000
Message-ID: <28106.c322701818@nixpkgs.nixlore.dev>
In-Reply-To: <28106@nixpkgs.nixlore.dev>
References: <28106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28106#issuecomment-322701818
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I implemented the `export LD=$CC` workaround in 9fab349ef5. Feel free to reopen this if you don't think the fix to be adequate.
