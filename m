From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-httpd: adopt mozilla's SSL configuration recommendation
Date: Sun, 22 Nov 2015 14:16:33 +0000
Message-ID: <10231.c158762551@nixpkgs.nixlore.dev>
In-Reply-To: <10231@nixpkgs.nixlore.dev>
References: <10231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10231#issuecomment-158762551
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm My PR #10468 changes the default libssl implementation of all packages to libressl. There are some exceptions because libressl removed some deprecated APIs like compression or rand_egd which are somehow required by some packages. Bottom line: I'm using libressl on my desktops and servers successfully.
