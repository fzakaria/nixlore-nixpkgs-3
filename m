From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobjectIntrospection: fix darwin build
Date: Wed, 23 Mar 2016 01:21:33 +0000
Message-ID: <14134.c200109425@nixpkgs.nixlore.dev>
In-Reply-To: <14134@nixpkgs.nixlore.dev>
References: <14134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14134#issuecomment-200109425
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this a dependency of lots of things? Will it cause a big rebuild due to the `configureFlags` change?
