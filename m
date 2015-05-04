From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add zam-plugins: a set of audio plugins
Date: Mon, 04 May 2015 14:29:36 +0000
Message-ID: <7685.c98726838@nixpkgs.nixlore.dev>
In-Reply-To: <7685@nixpkgs.nixlore.dev>
References: <7685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7685#issuecomment-98726838
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Typically only stable versioned releases should be used as the default.  I would recommend adding a stable release as the default and add a separate derivation for the git version in addition if you feel it is necessary, which is how situations like this are typically handled.

Also a note that the policy when using git commits is to use the date of the commit as the version, e.g. `zam-plugins-git-YYYY-MM-DD`
