From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] startkde: default to breeze instead of plastik on a fresh login
Date: Thu, 04 Aug 2016 15:46:06 +0000
Message-ID: <17404.c237594713@nixpkgs.nixlore.dev>
In-Reply-To: <17404@nixpkgs.nixlore.dev>
References: <17404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17404#issuecomment-237594713
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merged via 9a295516367eab1505e758ada2f9b1d080c44533. There was actually a packaging bug in KWin which prevented it from picking up the Breeze decoration theme by default, so we didn't need that in the end. However, it still doesn't detect the cursor theme.
