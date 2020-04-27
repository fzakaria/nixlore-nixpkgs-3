From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-oss: init at 1.44.2
Date: Mon, 27 Apr 2020 16:35:23 +0000
Message-ID: <86122.c620096960@nixpkgs.nixlore.dev>
In-Reply-To: <86122@nixpkgs.nixlore.dev>
References: <86122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86122#issuecomment-620096960
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see some advantages of building vscode from source:

- the ability to apply NixOS-specific patches
- shared electron binaries between this and other packages
- One vendor less to trust
- Better portability
