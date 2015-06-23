From: "adevress" <adevress@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: include libnss_sss.so
Date: Tue, 23 Jun 2015 12:53:48 +0000
Message-ID: <1868.c114486970@nixpkgs.nixlore.dev>
In-Reply-To: <1868@nixpkgs.nixlore.dev>
References: <1868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1868#issuecomment-114486970
X-GitHub-Login: adevress
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thx for your answers :)

In case of fetchgit yes, but the problem affect some other derivations.

coreutils for instance. 
coreutils just refuse to build due to a test failure, the tests battery of coreutils test group/shadow related calls and fail for the same reason.
