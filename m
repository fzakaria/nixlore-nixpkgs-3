From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] avahi: set service directory and refactor module
Date: Sun, 02 Jun 2019 21:03:21 +0000
Message-ID: <62153.c498065298@nixpkgs.nixlore.dev>
In-Reply-To: <62153@nixpkgs.nixlore.dev>
References: <62153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62153#issuecomment-498065298
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I updated the PR to include most of the suggested changes. I'd like to wait for feedback on the renaming of the two options before adding these changes.
> Also rebased on staging.

The renaming of the options were essentially nitpicks and didn't really need a response.
This looks good to me :+1: thank you for being so responsive to our requests.

Lastly, it's always a good idea to actually test the service. And specifically `extraServiceFiles`.
I'll try to perform this today in a NixOS vm.
