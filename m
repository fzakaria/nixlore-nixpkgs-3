From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_{4_8,grsec_nixos}: patch to fix build failure
Date: Tue, 13 Dec 2016 15:42:06 +0000
Message-ID: <21118.c266772315@nixpkgs.nixlore.dev>
In-Reply-To: <21118@nixpkgs.nixlore.dev>
References: <21118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21118#issuecomment-266772315
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit that fixed this upstream only went to 4.9:
````
commit 57891633eeef60e732e045731cf20e50ee80acb4
Author: David Michael <david.michael@coreos.com>
Date:   Tue Nov 29 11:15:12 2016 -0800

    crypto: rsa - Add Makefile dependencies to fix parallel builds
````

I asked Greg KH to apply them to 4.8, so they will appear in the next 4.8.y release.
