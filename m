From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform: provide plugins for 0.10
Date: Wed, 30 Aug 2017 13:13:07 +0000
Message-ID: <28729.c325985821@nixpkgs.nixlore.dev>
In-Reply-To: <28729@nixpkgs.nixlore.dev>
References: <28729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28729#issuecomment-325985821
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any thoughts on `withPlugins` vs. `withProviders`? The only plugins I've heard of are providers but I don't know if it's planned to be exclusively providers.

Also @shlevy, are you saying you'd prefer `withPlugins` to take a function like I had in my example?
