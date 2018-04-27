From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: USB redirect still broken in virt-viewer
Date: Fri, 27 Apr 2018 11:07:32 +0000
Message-ID: <39596.c384939399@nixpkgs.nixlore.dev>
In-Reply-To: <39596@nixpkgs.nixlore.dev>
References: <39596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39596#issuecomment-384939399
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The difference is that the dependency management should be part of the package management.
For example, if I want to add an option to a package to allow a specific user to access and redirect USB, I'm fine with it. But if I require a user to manually add another package which is a dependency to get another package working, is strange.
