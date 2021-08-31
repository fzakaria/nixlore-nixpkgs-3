From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement NixOS container networking with networkd
Date: Tue, 31 Aug 2021 11:44:48 +0000
Message-ID: <69414.c909159831@nixpkgs.nixlore.dev>
In-Reply-To: <69414@nixpkgs.nixlore.dev>
References: <69414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69414#issuecomment-909159831
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I figured I could give a small update here:

* the actual container implementation from the branch I linked above works quite fine, I'm using it for my own stuff for quite a while now.
* I'm currently working on a replacement for imperative containers (this time written in Python since I consider it to be more accessible than Perl). It has *less* features (since most stuff can be done now via `machinectl`) and also aims to support more container features (such as extra-containers does).
* There's a draft for an RFC lying around locally, but it's still missing a few things and perhaps requires some polishing.

All in all, I'm hoping to actually "release" something in a foreseeable future :) 

(and thanks for your patience :p)
