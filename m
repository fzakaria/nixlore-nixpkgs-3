From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkPythonDerivation: obey a dontWrapPythonPrograms attribute
Date: Sat, 27 May 2017 01:14:03 +0000
Message-ID: <26142.c304416673@nixpkgs.nixlore.dev>
In-Reply-To: <26142@nixpkgs.nixlore.dev>
References: <26142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26142#issuecomment-304416673
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The two failures appear to be because of log limits exceeding again - it would be nice if some more people could do some local builds of this because I'm having trouble building current `python35Packages.django_hijack` with-or-without this patch and would like to to make sure it's a totally independent failure.
