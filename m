From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pharo VM is old
Date: Thu, 13 Apr 2017 09:57:29 +0000
Message-ID: <24616.c293846028@nixpkgs.nixlore.dev>
In-Reply-To: <24616@nixpkgs.nixlore.dev>
References: <24616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24616#issuecomment-293846028
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Have to think about a new approach, possibly to replicate whatever their Jenkins CI is doing both in terms of build steps and also deciding which commits from their master branch are shippable.

Maybe just implement our own nightly-beta-stable loop on top of their 
nightly picks, with promotion being based of complaints not being 
applicable to the good candidate?
