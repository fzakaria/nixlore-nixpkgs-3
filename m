From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: expose more postgresql initdb flags
Date: Thu, 22 Sep 2016 15:50:11 +0000
Message-ID: <18829.c248944198@nixpkgs.nixlore.dev>
In-Reply-To: <18829@nixpkgs.nixlore.dev>
References: <18829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18829#issuecomment-248944198
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably not (you don't always init new DB, sometime you want to start postgres with existsing DB, and locale guaranties are lost). But exposing `initdb` additional flags as nixos options would be an improvement.
