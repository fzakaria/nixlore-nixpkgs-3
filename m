From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: upgrade QGIS to 3.10.2
Date: Wed, 29 Jan 2020 15:02:14 +0000
Message-ID: <78755.c579795784@nixpkgs.nixlore.dev>
In-Reply-To: <78755@nixpkgs.nixlore.dev>
References: <78755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78755#issuecomment-579795784
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pyproj seems to have proj-6.3.0 support as a work in progress ([pyproj4/pyproj#487](https://github.com/pyproj4/pyproj/issues/487)) planned for release 2.5.0.
> 
> We might have to wait for it before all this can be finalized.

Should the GDAL/OGR update wait for that, too, or can we bump that while leaving the rest alone?

A PR for it is ready now: #78774
