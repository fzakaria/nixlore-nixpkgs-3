From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse: 1.2.1 -> 1.3.0
Date: Fri, 16 Aug 2019 10:59:07 +0000
Message-ID: <66677.c521971536@nixpkgs.nixlore.dev>
In-Reply-To: <66677@nixpkgs.nixlore.dev>
References: <66677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66677#issuecomment-521971536
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the module as well.
Please keep in mind that `config.package` now needs to have `sd-notify` support.
