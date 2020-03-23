From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpaks can't be run/installed without org.freedesktop.Accounts interface
Date: Mon, 23 Mar 2020 15:15:45 +0000
Message-ID: <81284.c602665821@nixpkgs.nixlore.dev>
In-Reply-To: <81284@nixpkgs.nixlore.dev>
References: <81284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81284#issuecomment-602665821
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this issue can now be closed, https://github.com/NixOS/nixpkgs/issues/81284#issuecomment-601245931 states that without libmalcontent we shouldn't be making any calls to accountsservice if you don't have it. The SSL issue is separate.
