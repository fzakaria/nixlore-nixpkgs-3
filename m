From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Python-gnutls fixed + various new python libraries
Date: Thu, 16 Jun 2016 14:54:52 +0000
Message-ID: <15949.c226510106@nixpkgs.nixlore.dev>
In-Reply-To: <15949@nixpkgs.nixlore.dev>
References: <15949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15949#issuecomment-226510106
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @FRidh, I had to package Pympler, as the tests were written with that framework. That was broken due to some test that failed. Now builds after patching that test out (which was only relevant on Python 2.5 according to the devs). 

Now builds, added -> huge amount of tests for attrs work perfectly.
