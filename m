From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update Vulkan packages
Date: Sat, 30 Mar 2019 22:52:53 +0000
Message-ID: <55959.c478296371@nixpkgs.nixlore.dev>
In-Reply-To: <55959@nixpkgs.nixlore.dev>
References: <55959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55959#issuecomment-478296371
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed with @Ralith on IRC, I don't think we need to include these headers just for backwards compatibility. They were removed from `vulkan-loader` upstream some time ago, it's up to the people using it to read the release notes that the headers aren't included anymore.
