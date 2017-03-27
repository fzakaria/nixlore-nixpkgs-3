From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: demos: fix cube/cubepp
Date: Mon, 27 Mar 2017 22:29:24 +0000
Message-ID: <24381.c289605306@nixpkgs.nixlore.dev>
In-Reply-To: <24381@nixpkgs.nixlore.dev>
References: <24381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24381#issuecomment-289605306
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks.  This looks good to me.  I assume these are the only two demo executables that need this in the current sdk?  There used to be 'tri', but I think that got removed.

Also, 'smoketest' doesn't need cwd set, does it?
