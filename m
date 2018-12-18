From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vsftpd: compile with OpenSSL for SSL support
Date: Tue, 18 Dec 2018 15:08:31 +0000
Message-ID: <51864.c448252177@nixpkgs.nixlore.dev>
In-Reply-To: <51864@nixpkgs.nixlore.dev>
References: <51864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51864#issuecomment-448252177
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you try building with OpenSSL 1.1?
[Looking at Arch PKGBUILD](https://git.archlinux.org/svntogit/community.git/tree/trunk/PKGBUILD?h=packages/vsftpd#n43) it seems it may fail
