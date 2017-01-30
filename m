From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: 1.0.26.0 -> 1.0.39.1
Date: Mon, 30 Jan 2017 17:33:13 +0000
Message-ID: <22284.c276129639@nixpkgs.nixlore.dev>
In-Reply-To: <22284@nixpkgs.nixlore.dev>
References: <22284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22284#issuecomment-276129639
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar If we keep the patch, I don't see what we gain by rolling back `XDG_DATA_DIRS`.

I still think it would be reasonable to just put the manifests in `/run/current-system/sw/share`, and leave the XDG paths as they were, but there were fair arguments made against that in the other thread.

@Ralith ?
