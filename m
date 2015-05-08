From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: update default version to 4.9
Date: Fri, 08 May 2015 14:21:43 +0000
Message-ID: <7738.c100245814@nixpkgs.nixlore.dev>
In-Reply-To: <7738@nixpkgs.nixlore.dev>
References: <7738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7738#issuecomment-100245814
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, isn't this what staging is for, to test these changes? If it breaks everything, obviously we shouldn't do it, but otherwise what better way to test the bleeding edge of a compiler than by compiling everything?

As for the ABI change, I was planning to see if we can't remove all usages of pre-5 in nixpkgs. If not, we can stick with the old ABI until we can.
