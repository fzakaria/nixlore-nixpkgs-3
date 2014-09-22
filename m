From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: orc fails in testsuite
Date: Mon, 22 Sep 2014 18:38:26 +0000
Message-ID: <4204.c56419080@nixpkgs.nixlore.dev>
In-Reply-To: <4204@nixpkgs.nixlore.dev>
References: <4204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4204#issuecomment-56419080
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the point of the issue is to _make orc build_, which is fixed on master. Ping us if it needs disabling on release as well. (Sadly, at least some of the bugs I encountered are only reproducible on some HW.)
