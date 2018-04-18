From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-openid: init at 2.2.5
Date: Wed, 18 Apr 2018 19:18:43 +0000
Message-ID: <38788.c382499330@nixpkgs.nixlore.dev>
In-Reply-To: <38788@nixpkgs.nixlore.dev>
References: <38788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38788#issuecomment-382499330
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> that claim about «more than one» is an idealistic dream which doesn't correspond to what actually happens with TeXLive, LibreOffice etc. Using it as a gatekeeping criteria seems a bit too much to me.

I don't know if you can compare them. With the information that's been given to me in these PR's we deal here with apparently quite some outdated and unmaintained dependencies.

I'm not against having `sage` or `sagenb` in. Before going on, which one are we now really talking about Since I've seen PR's related to `sagenb`, and then the discussion shifted to `sage`.

> has already managed to create a working Sage package

Great!

> I do agree with your policy of marking things as broken if problems arise and are not fixed quickly by somebody, but in case of a Sage dependency it is quite likely that once there are actual problems there will be either a patch or a Sage version not needing the package (in this case dropping sounds completely natural)

See the linked thread https://github.com/sagemath/sagenb/issues/440. They're not moving that fast.
