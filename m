From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cum: init at 0.9.1
Date: Wed, 19 Jun 2019 05:26:36 +0000
Message-ID: <63498.c503411588@nixpkgs.nixlore.dev>
In-Reply-To: <63498@nixpkgs.nixlore.dev>
References: <63498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63498#issuecomment-503411588
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a reason you're fetching from GitHub and not from PyPi? I think when possible its preferred to use PyPi, but I could be wrong.

I was under the impression that this was mostly for libraries, but looking through other packages it seems like PyPi is preferred, changed.

>Why do you remove the license and tests? Are the tests broken? If so you might want to document the reason in a comment, so that they can be enabled if they're fixed.

Added comment.
