From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add and update vim plugins
Date: Sun, 15 Dec 2019 23:55:08 +0000
Message-ID: <75683.c565860506@nixpkgs.nixlore.dev>
In-Reply-To: <75683@nixpkgs.nixlore.dev>
References: <75683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75683#issuecomment-565860506
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@softinio no, having a single PR is fine, it just needs to adhere to https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/vim.section.md#adding-new-plugins-to-nixpkgs

You should have one commit where you run the update script. Then a commit for each package you add. each plugin addition can be thought of a separate package
