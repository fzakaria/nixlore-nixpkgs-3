From: "maxigit" <maxigit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't activate php in httpd
Date: Sun, 01 Feb 2015 21:17:16 +0000
Message-ID: <6073.c72384670@nixpkgs.nixlore.dev>
In-Reply-To: <6073@nixpkgs.nixlore.dev>
References: <6073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6073#issuecomment-72384670
X-GitHub-Login: maxigit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the problem. I was using version 14.04 whereas enablePHP has been added in 14.12.
