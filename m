From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emby: 3.4.1.0 -> 3.5.2.0
Date: Sun, 16 Sep 2018 02:20:43 +0000
Message-ID: <44884.c421674209@nixpkgs.nixlore.dev>
In-Reply-To: <44884@nixpkgs.nixlore.dev>
References: <44884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44884#issuecomment-421674209
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@numinit 
Seems like this is [triggered](
https://github.com/MediaBrowser/Emby/blob/f1998b6aa926269761071990e829ae4f5b351745/Emby.Server.Implementations/ApplicationHost.cs#L1846)

`System.UnauthorizedAccessException`
It should be able to overwrite since it's `true`. (maybe permissions?)

I think you can delete it and it'll just copy this plugin.
