From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs-w3m: Update 2013-03-21 -> 2019-02-20
Date: Tue, 06 Aug 2019 09:42:17 +0000
Message-ID: <56133.c518594993@nixpkgs.nixlore.dev>
In-Reply-To: <56133@nixpkgs.nixlore.dev>
References: <56133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56133#issuecomment-518594993
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like us to completely drop this package and rely on melpa packages where possible.

@clefru Could you instead apply an override to the melpa generated package? That would make `w3m` easy to update with the rest of the melpa.

edit: It turns out we already have such an override, if that's working we should drop this package.
