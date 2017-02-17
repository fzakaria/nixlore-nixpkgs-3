From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awesome-4.0: Add optional hicolor-icon-theme for theme support
Date: Fri, 17 Feb 2017 18:36:57 +0000
Message-ID: <22888.c280730816@nixpkgs.nixlore.dev>
In-Reply-To: <22888@nixpkgs.nixlore.dev>
References: <22888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22888#issuecomment-280730816
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar i had to add it to my environment.systemPackages for it to work; didn't add it to package, though I am trying to test it in VM, but the store is not writeable in build-vm so I am not having success and can't find a setting to enable writablestore
