From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate propagatedUserEnvPkgs
Date: Thu, 05 Jul 2018 09:50:35 +0000
Message-ID: <43049.c402669030@nixpkgs.nixlore.dev>
In-Reply-To: <43049@nixpkgs.nixlore.dev>
References: <43049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43049#issuecomment-402669030
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the website:

> The latest and recommended version of Nix is 2.0.4. The quickest way to install it on Linux and macOS is to run the following in a shell (as a user other than root):

Given that and your information, a deprecation is the least that could be done. Straight up deletion of `propagatedUserEnvPkgs` and using whatever works now is also fine with me as long as people can upgrade to Nix 2.
