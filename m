From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode{,ium}: 1.35.1
Date: Wed, 19 Jun 2019 13:12:31 +0000
Message-ID: <63107.c503554633@nixpkgs.nixlore.dev>
In-Reply-To: <63107@nixpkgs.nixlore.dev>
References: <63107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63107#issuecomment-503554633
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update isn't fully backwards compatible, the `vscodium` binary was renamed to `codium`. (See https://github.com/VSCodium/vscodium/pull/176). Do we want to symlink this?
