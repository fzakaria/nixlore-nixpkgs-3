From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedrive: 2.3.13 -> 2.4.1
Date: Mon, 25 May 2020 09:16:57 +0000
Message-ID: <86707.r417576498@nixpkgs.nixlore.dev>
In-Reply-To: <86707@nixpkgs.nixlore.dev>
References: <86707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86707#pullrequestreview-417576498
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Just build the application with this patch on top and it seems to work fine (it is my first time using it so I may not know all the details to look out for yet).

The current 2.3.13 does no longer work with OneDrive (for Business).
We should think about backporting it to stable.

Reviewed-by: fadenb <fadenb@users.noreply.github.com>
