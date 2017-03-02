From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update vscode
Date: Thu, 02 Mar 2017 23:58:01 +0000
Message-ID: <23410.c283821982@nixpkgs.nixlore.dev>
In-Reply-To: <23410@nixpkgs.nixlore.dev>
References: <23410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23410#issuecomment-283821982
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Every time I update this package, I have to do the exact same steps every single time. So I wrote a script to automate most of this (it just prints out the various bits of the derivation that need to change), and checked it in as part of this PR. 

Is this OK?
