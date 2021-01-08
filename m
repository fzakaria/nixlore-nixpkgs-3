From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/etc: sanitize /etc setup script
Date: Fri, 08 Jan 2021 13:23:14 +0000
Message-ID: <41276.c756753435@nixpkgs.nixlore.dev>
In-Reply-To: <41276@nixpkgs.nixlore.dev>
References: <41276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41276#issuecomment-756753435
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you can use `toJSON` and pass the path to the derivation. In that case its probably clearer to rewrite this script in Python.
