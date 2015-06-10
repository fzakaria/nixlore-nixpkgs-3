From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PS/2 Microsoft keyboard stopped working in init ramdisk
Date: Wed, 10 Jun 2015 10:55:21 +0000
Message-ID: <1592.c110699326@nixpkgs.nixlore.dev>
In-Reply-To: <1592@nixpkgs.nixlore.dev>
References: <1592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1592#issuecomment-110699326
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I committed a fix: force load of atkbd, master and release-14.12.
