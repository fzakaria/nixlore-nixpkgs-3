From: "a4blue" <a4blue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sabnzbd: 5.1.3 -> 5.2.0
Date: Tue, 22 Dec 2026 20:30:35 +0000
Message-ID: <605668.c7966596566@nixpkgs.nixlore.dev>
In-Reply-To: <605668@nixpkgs.nixlore.dev>
References: <605668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605668#issuecomment-7966596566
X-GitHub-Login: a4blue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a thought:
sabnzbd is the only user of sabctools, why not keep the package version in step to the sabnzbd requirement ? it would avoid the override in the package build
