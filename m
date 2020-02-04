From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeKernelHeaders: expose via passthru, support kernel 5.3 and newer
Date: Tue, 04 Feb 2020 08:26:29 +0000
Message-ID: <77103.c581795246@nixpkgs.nixlore.dev>
In-Reply-To: <77103@nixpkgs.nixlore.dev>
References: <77103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77103#issuecomment-581795246
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there may still be a reason to expose makeKernelHeaders when working with non-mainline features. However the features I wanted were merged around 5.0, so updating to 5.5 is sufficient. Going to close in favor of the update.
