From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: add buildPythonPackage.overridePythonPackage method.
Date: Wed, 09 Aug 2017 14:52:23 +0000
Message-ID: <26155.c321279629@nixpkgs.nixlore.dev>
In-Reply-To: <26155@nixpkgs.nixlore.dev>
References: <26155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26155#issuecomment-321279629
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh right, didn't think of the shadowing when I wrote that comment. But perhaps then, `overridePythonAttrs` would fit the existing naming scheme better?
