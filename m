From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Wrap k3b with PATH to required tools
Date: Wed, 26 Mar 2014 20:40:54 +0000
Message-ID: <2039.c38736614@nixpkgs.nixlore.dev>
In-Reply-To: <2039@nixpkgs.nixlore.dev>
References: <2039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2039#issuecomment-38736614
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a strong opinion in this case, but in general I prefer wrapped tools to be _first_ in PATH, so that stuff installed in a user profile cannot mess with installed applications.

Is the reason to let cdrkit etc. from user profile "win" over the cdrkit used for wrapping to be more compatible with the current behaviour or are there times when you really need to override the tools and cannot afford a rebuild?
