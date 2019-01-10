From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.xml2rfc: fix build
Date: Thu, 10 Jan 2019 08:43:27 +0000
Message-ID: <53724.c453014829@nixpkgs.nixlore.dev>
In-Reply-To: <53724@nixpkgs.nixlore.dev>
References: <53724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53724#issuecomment-453014829
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> when the tests are ran. Not sure if it's important.

Could be fixed by setting `HOME` to a temporary directory in the check phase.

> Also seeing six in requirements.txt and it's missing here.

Good catch! Not exactly sure why it built successfully, but I added this for now :)
