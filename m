From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restrict nixpkgs
Date: Fri, 11 Mar 2016 18:24:05 +0000
Message-ID: <13625.c195487832@nixpkgs.nixlore.dev>
In-Reply-To: <13625@nixpkgs.nixlore.dev>
References: <13625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13625#issuecomment-195487832
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also question we why need to steer people towards free alternatives. IMO any software running with wine will be inherently more clunky. The experience of using such software should change more "hearts and minds" than a blanket prohibition of "redundant" proprietary software that only invites suspicion.

I do agree however that packages that rely on files that cannot be downloaded are really not true packages. Just as one might not want to accidentally install unfree software, one might not want to accidentally install packages that require extra manual setup. With enough mind tricks :), these are orthogonal concerns, and thus I think should be handled with orthogonal package metadata.
