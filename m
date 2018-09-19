From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yabar: test and module are broken
Date: Wed, 19 Sep 2018 21:44:02 +0000
Message-ID: <46899.c422968893@nixpkgs.nixlore.dev>
In-Reply-To: <46899@nixpkgs.nixlore.dev>
References: <46899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46899#issuecomment-422968893
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had a short look at this. The module works perfectly fine with `yabar-unstable`, the stable version seems to have several issues. Let's see if I can fix it or `yabar-stable` as well, otherwise we may need to restrict the module for `yabar-unstable` (which is fairly usable as well AFAIK).
