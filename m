From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add armv7a-linux system
Date: Thu, 13 Dec 2018 02:04:35 +0000
Message-ID: <51628.c446815346@nixpkgs.nixlore.dev>
In-Reply-To: <51628@nixpkgs.nixlore.dev>
References: <51628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51628#issuecomment-446815346
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't right. If compiling the same thing with cross results in `armv7a`  when the one natively detected is `armv7l`, then the cross compiler definition in Nixpkgs is wrong and should be fixed instead of this change.
