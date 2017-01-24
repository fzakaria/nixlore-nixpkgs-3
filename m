From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: upgrade from 3.1.0 to 3.2.0
Date: Tue, 24 Jan 2017 13:26:20 +0000
Message-ID: <22084.c274801842@nixpkgs.nixlore.dev>
In-Reply-To: <22084@nixpkgs.nixlore.dev>
References: <22084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22084#issuecomment-274801842
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cpages Ok I amended the commit and forced pushed it to my PR so that all files that were downloaded during the build are now fetched to the nix store.

This PR should now supersede  #21552.
