From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeCAD segmentation fault
Date: Thu, 26 Sep 2019 13:30:22 +0000
Message-ID: <42790.c535502692@nixpkgs.nixlore.dev>
In-Reply-To: <42790@nixpkgs.nixlore.dev>
References: <42790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42790#issuecomment-535502692
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am no longer able to reproduce this on the latest unstable.

There we definitely no qt applications in the user env.

Gfx is onboard intel on both the machines where it previously segfaulted and now is ok.

glxgears is fine. 

Closing this as it can no longer be reproduced.
