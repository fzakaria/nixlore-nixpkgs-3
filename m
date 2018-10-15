From: "bavramor" <bavramor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome3 - Can't login google-account with online-accounts
Date: Mon, 15 Oct 2018 13:31:22 +0000
Message-ID: <48424.c429853268@nixpkgs.nixlore.dev>
In-Reply-To: <48424@nixpkgs.nixlore.dev>
References: <48424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48424#issuecomment-429853268
X-GitHub-Login: bavramor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I am using Nvidia. This helps: [#32580](https://github.com/NixOS/nixpkgs/issues/32580)
Thanks so much! This works:
{
environment.variables.WEBKIT_DISABLE_COMPOSITING_MODE = "1";
}
