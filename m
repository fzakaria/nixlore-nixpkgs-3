From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Azure version of NixOS blob
Date: Mon, 27 Apr 2020 07:43:58 +0000
Message-ID: <36262.c619796274@nixpkgs.nixlore.dev>
In-Reply-To: <36262@nixpkgs.nixlore.dev>
References: <36262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36262#issuecomment-619796274
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens the thing that works for me is this: https://github.com/idontgetoutmuch/nix-config#nixos-on-azure using https://github.com/idontgetoutmuch/nixpkgs/commits/azure-bis which is a fork of your work which I can no longer find. I think the new method ought to work for me but sadly didn't: https://github.com/NixOS/nixpkgs/issues/86005. I've destroyed my ubuntu image so I can't give you any more details without creating a new one. Ideally for me this would all work on macos so I don't have to create an ubuntu image.

My goal was to have nixos running on a GPU machine so I could use tensorflow and https://hackage.haskell.org/package/accelerate via GPU. I don't have a requirement for either of these at the moment but that could easily change.

I am very grateful for all the work you are doing on this. Let me know if I can help somehow but I should warn you I am not very skilled either at nix or azure.
