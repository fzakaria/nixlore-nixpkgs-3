From: "jascase901" <jascase901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grass: compile with libBLAS
Date: Sun, 17 Sep 2017 18:54:25 +0000
Message-ID: <29081.c330071806@nixpkgs.nixlore.dev>
In-Reply-To: <29081@nixpkgs.nixlore.dev>
References: <29081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29081#issuecomment-330071806
X-GitHub-Login: jascase901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl
Sorry I didn't notice this 
It worked on my ubuntu 16.04 machine. I tried again on a centos 7 machine, but it failed complaining about /lib64/libexpat.so. Being impure.

I was able to fix it by hardcoding the location of the nix version of libexpat in its .nix file.
