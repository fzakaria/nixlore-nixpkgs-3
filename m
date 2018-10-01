From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Patchwork
Date: Mon, 01 Oct 2018 07:39:51 +0000
Message-ID: <35334.c425815988@nixpkgs.nixlore.dev>
In-Reply-To: <35334@nixpkgs.nixlore.dev>
References: <35334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35334#issuecomment-425815988
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"Import-from-derivation": `import (runCommand "foo" {} "echo 42 > $out")`
