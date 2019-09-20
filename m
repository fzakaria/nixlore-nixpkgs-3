From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: avr-gcc can't find limits.h
Date: Fri, 20 Sep 2019 23:00:19 +0000
Message-ID: <69172.c533737583@nixpkgs.nixlore.dev>
In-Reply-To: <69172@nixpkgs.nixlore.dev>
References: <69172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69172#issuecomment-533737583
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that it looks like we removed the test for the existence of limits.h based on [this comment](https://github.com/NixOS/nixpkgs/pull/48286#issuecomment-430380041). However, it sounds like maybe avr-gcc needs some way of finding limits.h?
