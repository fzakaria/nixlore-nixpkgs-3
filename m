From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arelle: 2017-08-24 -> 2017-10-07
Date: Tue, 10 Oct 2017 10:03:20 +0000
Message-ID: <30272.c335424486@nixpkgs.nixlore.dev>
In-Reply-To: <30272@nixpkgs.nixlore.dev>
References: <30272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30272#issuecomment-335424486
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis fails because nox wants to build `python27Packages.arelle`, `python36Packages.arelle` etc, which are now disabled. I have tested `arelle` (= `python34Packages.arelle`) on NixOS.
