From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] a single version attribute for expressions previously using "majorVersion"
Date: Sat, 03 Mar 2018 11:20:53 +0000
Message-ID: <36168.c370140002@nixpkgs.nixlore.dev>
In-Reply-To: <36168@nixpkgs.nixlore.dev>
References: <36168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36168#issuecomment-370140002
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm Notice that now nix has a `splitVersion` primop: https://github.com/NixOS/nix/pull/1870. Consider using it.
