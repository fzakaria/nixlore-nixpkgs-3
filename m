From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] gnome3.20: init at 3.20.0
Date: Tue, 29 Mar 2016 12:13:08 +0000
Message-ID: <14290.c202862083@nixpkgs.nixlore.dev>
In-Reply-To: <14290@nixpkgs.nixlore.dev>
References: <14290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14290#issuecomment-202862083
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the relevant section of [readme](https://git.gnome.org/browse/gtk+/plain/README.in?id=3.20.0) suggests there might be some compatibility issues, e.g. require some CSS theming changes (again). I can't see how serious it might be, but I think we can chance this on master/staging.
