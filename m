From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: Remove libGLU_combined
Date: Tue, 12 Nov 2019 13:24:07 +0000
Message-ID: <73261.c552891361@nixpkgs.nixlore.dev>
In-Reply-To: <73261@nixpkgs.nixlore.dev>
References: <73261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73261#issuecomment-552891361
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais There are zero packages depending on it and even older "supported" Qt versions break relatively often. 
I don't see any reason to keep it around, it only adds maintenance burden and longer build times for testing these kind of large changes.

If someone else is willing to put in the work to fix Qt 5.9, sure, keep it. But I'm not going to do it.
