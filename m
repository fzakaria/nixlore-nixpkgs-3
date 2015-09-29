From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: redshift-gtk: Can't find GTK
Date: Tue, 29 Sep 2015 10:41:09 +0000
Message-ID: <10097.c144021122@nixpkgs.nixlore.dev>
In-Reply-To: <10097@nixpkgs.nixlore.dev>
References: <10097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10097#issuecomment-144021122
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@khumba: please give `master` a whirl. `redshift-gtk` should now succesfully fail by default (`geoclue` performs an ironic pastiche of access control). Passing your location manually should work fine.
