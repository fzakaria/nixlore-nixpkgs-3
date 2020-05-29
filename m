From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: fix kernel config options
Date: Fri, 29 May 2020 12:48:57 +0000
Message-ID: <88946.c635954283@nixpkgs.nixlore.dev>
In-Reply-To: <88946@nixpkgs.nixlore.dev>
References: <88946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88946#issuecomment-635954283
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You just made me realize that a few kernel config options that I had explicitly disabled were being silently enabled by `common-config.nix`...
