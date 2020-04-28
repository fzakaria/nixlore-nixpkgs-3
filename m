From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r8125: 9.003.02 -> 9.003.05
Date: Tue, 28 Apr 2020 22:21:09 +0000
Message-ID: <85669.c620885710@nixpkgs.nixlore.dev>
In-Reply-To: <85669@nixpkgs.nixlore.dev>
References: <85669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85669#issuecomment-620885710
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe this should target staging because it forces a rebuild of the Linux kernel?? Not honestly sure about how the process for getting driver updates accepted works. Working on building locally in meantime, but running into a few build problems, looks like it's due to my machine though (e.g. running out of space).
