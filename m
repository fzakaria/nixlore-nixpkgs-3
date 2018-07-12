From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: npm electron-packager build to /lib64 location
Date: Thu, 12 Jul 2018 08:49:35 +0000
Message-ID: <43098.c404438882@nixpkgs.nixlore.dev>
In-Reply-To: <43098@nixpkgs.nixlore.dev>
References: <43098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43098#issuecomment-404438882
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks, it works now.
it use electron command to run js rather than building the target executable.
it's a good idea.
