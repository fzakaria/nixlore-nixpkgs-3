From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nbstripout: init at 0.3.0
Date: Mon, 08 May 2017 14:32:44 +0000
Message-ID: <25609.c299883890@nixpkgs.nixlore.dev>
In-Reply-To: <25609@nixpkgs.nixlore.dev>
References: <25609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25609#issuecomment-299883890
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to get it working on Python 2.7. Because this is basically an application, not a library, I moved it away from `python-modules` to `application/version-management`. `nbstripout` is a small shell tool that can be used as a filter in git or mercurial to preprocess Jupyter notebooks for version management so I thought this would be a proper place for it.
