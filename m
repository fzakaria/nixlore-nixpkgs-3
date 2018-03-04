From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] a single version attribute for expressions previously using "majorVersion"
Date: Sun, 04 Mar 2018 14:30:26 +0000
Message-ID: <36168.c370233465@nixpkgs.nixlore.dev>
In-Reply-To: <36168@nixpkgs.nixlore.dev>
References: <36168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36168#issuecomment-370233465
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to use `builtins.splitVersion` but still be backwards compatible.
