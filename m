From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spin: fix build
Date: Sat, 07 Apr 2018 15:10:18 +0000
Message-ID: <38542.c379476246@nixpkgs.nixlore.dev>
In-Reply-To: <38542@nixpkgs.nixlore.dev>
References: <38542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38542#issuecomment-379476246
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm...
I tried to use some free proxies on the internet to download the file ( `wget -e use_proxy=yes -e http_proxy=$proxyurl http://spinroot.com/spin/Src/spin648.tar.gz`), and indeed some proxies can download the file normally and some proxies got 403 forbidden.

Maybe we need to download from the dropbox mirror, which we used before
