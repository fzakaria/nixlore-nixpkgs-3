From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zoom is broken after update (channel 18.09 AND unstable)
Date: Mon, 14 Jan 2019 06:17:16 +0000
Message-ID: <52498.c453910101@nixpkgs.nixlore.dev>
In-Reply-To: <52498@nixpkgs.nixlore.dev>
References: <52498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52498#issuecomment-453910101
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't have anything named `.cache/*qml*`, and just deleting `.cache/zoom*` wasn't enough, but after I removed `.cache/*qt*`, then zoom-us worked for me again. Thanks for the tips, @svalaskevicius! This doesn't seem likely to be a NixOS specific bug, and it isn't clear to me there's any reasonable workaround the NixOS packaging could provide, so I think it makes sense to leave this issue closed, but I'm glad it was filed here where I could find it when I ran into this issue too. :smile:
