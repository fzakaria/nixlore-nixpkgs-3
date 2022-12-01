From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slack URL handler
Date: Thu, 01 Dec 2022 01:16:14 +0000
Message-ID: <18791.c1333006562@nixpkgs.nixlore.dev>
In-Reply-To: <18791@nixpkgs.nixlore.dev>
References: <18791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18791#issuecomment-1333006562
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was the work around: https://github.com/NixOS/nixpkgs/issues/18791#issuecomment-1193952677

Although I couldn't edit my xdg-open, it was readonly. I had to create a separate xdg-open script and make it ahead on the `$PATH`.
