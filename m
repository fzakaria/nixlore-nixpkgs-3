From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anarchism: init at 15.3-1
Date: Sun, 26 Jan 2020 13:28:24 +0000
Message-ID: <77009.c578501953@nixpkgs.nixlore.dev>
In-Reply-To: <77009@nixpkgs.nixlore.dev>
References: <77009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77009#issuecomment-578501953
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I have always found it strange that Debian packages this. Can't someone just browse the website?

Good point. It's probably intended for offline use. When the system crashes (and the internet is down) you might remember that anarchism can help to organize groups and want to study it.

Same can apply for the NixOS manual or man pages. I actually never used the installed manual.

>If this does fit nixpkgs, the C++ Annotations would be another good candidate.

I don't think we have rules for that, so it's a topic that can be discussed. It falls under the category documentation. I think if it's useful and people would use it, just package it.

It seems to exists only as debian package (and derivations): https://repology.org/project/c%2B%2B-annotations/versions
