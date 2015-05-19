From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] added flags/switches necessary to get openblas to compile on osx
Date: Tue, 19 May 2015 17:36:54 +0000
Message-ID: <7899.c103609081@nixpkgs.nixlore.dev>
In-Reply-To: <7899@nixpkgs.nixlore.dev>
References: <7899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7899#issuecomment-103609081
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah right, I've been building this with `pure-darwin` (actually come to think of it, it was the reason I switched to `pure-darwin` in the first place...). Well, seeing as technically that's an error with gfortran and not openblas, I'm not sure what the correct approach is. Certainly I could attempt to fix gfortran as well and put that commit on there (putting in a dependency on `binutils` seems pretty simple).
