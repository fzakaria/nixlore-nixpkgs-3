From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install mezzanine for python35
Date: Mon, 31 Oct 2016 15:41:08 +0000
Message-ID: <19989.c257329153@nixpkgs.nixlore.dev>
In-Reply-To: <19989@nixpkgs.nixlore.dev>
References: <19989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19989#issuecomment-257329153
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a PR (#20019) related to this issue.

At this point, mezzanine WILL NOT WORK with python-3.5. The mezzanine version we have is using django-1.6 which does not support python-3.5 (see .https://docs.djangoproject.com/en/1.10/releases/1.6/).

We will need to update mezzanine version in nixpkgs at some point to fix this properly.
