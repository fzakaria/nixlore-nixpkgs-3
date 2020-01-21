From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotatogram-desktop: init at 1.1.5
Date: Tue, 21 Jan 2020 23:54:07 +0000
Message-ID: <75210.c576942088@nixpkgs.nixlore.dev>
In-Reply-To: <75210@nixpkgs.nixlore.dev>
References: <75210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75210#issuecomment-576942088
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you mean by "package repos"? nixpkgs is a package repo, does not?
> If you mean that I should submit them directly to the software developers, then this is in progress
> But question is what I should do with them in the derivation

Once the upstream package (such as kaotatogram-desktop) has merged the PRs relating to the patches, then just package the messenger as normal. But then you don't have to apply patches
