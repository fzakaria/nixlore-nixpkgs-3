From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] networkd: don't managed interfaces set up by script
Date: Wed, 21 Aug 2019 07:51:13 +0000
Message-ID: <48811.c523340998@nixpkgs.nixlore.dev>
In-Reply-To: <48811@nixpkgs.nixlore.dev>
References: <48811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48811#issuecomment-523340998
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still helpfull on my system where `networking.useNetworkd = true` otherwise the routes on virbr0 are lost.
