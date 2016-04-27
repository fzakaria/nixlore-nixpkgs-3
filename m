From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numpy: add version 1.9
Date: Wed, 27 Apr 2016 15:11:27 +0000
Message-ID: <14976.c215114977@nixpkgs.nixlore.dev>
In-Reply-To: <14976@nixpkgs.nixlore.dev>
References: <14976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14976#issuecomment-215114977
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adnelson 

> Also I'm not sure why you asked me to create a new PR earlier if you were going to object to it...

I am not objecting to it, at all. The reason I asked for new PR's was because there were multiple unrelated changes/packages in the PR, and so they could be discussed separately.

And I was wondering why you really need this version of `numpy` here, especially because right now we're not building any binaries. I'm all for having multiple versions, which is why in my PR's on automating some of the url/hash fetching I included all available versions and added a version parameter so it would be possible to just override and we would not need to add explicit versions like this.

> since I'm not changing the version, but adding a new version, I'm not sure how that formatting rule applies. (EDIT: I guess "init at 1.9"...? except I'm not initing. Is add version 1.9 really that problematic of a commit message?)

We all now what you mean. It's just to add a bit of structure to the messages and making it easier to grep through the log. And indeed, `numpy` is already there, so it is not an init for `numpy`, but it is for the attribute `numpy_1_9`. Consider it nitpicking.

Anyway, if you could update it to using the pypi mirror as url I'll merge it.
