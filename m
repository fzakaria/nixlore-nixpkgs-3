From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant fails to load when component doesn't have dependencies
Date: Fri, 25 May 2018 12:54:57 +0000
Message-ID: <41028.c392049108@nixpkgs.nixlore.dev>
In-Reply-To: <41028@nixpkgs.nixlore.dev>
References: <41028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41028#issuecomment-392049108
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The alternative is to define in ```parse-requirements.py``` which components have dependencies on others. That would have to be manually maintained (which isn't ideal) but would be a quick way to get things going.
