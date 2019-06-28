From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: Always include /run/opengl-driver(-32)/share in search path.
Date: Fri, 28 Jun 2019 23:26:23 +0000
Message-ID: <62869.c506904428@nixpkgs.nixlore.dev>
In-Reply-To: <62869@nixpkgs.nixlore.dev>
References: <62869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62869#issuecomment-506904428
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I have full context, but it looks like this is part of a larger effort to allow things linked against vulkan-loader to Just Work without depending on the environment? That seems reasonable and I don't see any issues (and I'm glad to see upstreaming in progress!), it was just a surprise.
