From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libgltf (libreoffice dep) broken again: autogeneration of libreoffice-srcs.nix wipes out a fix
Date: Thu, 21 Jan 2016 16:12:56 +0000
Message-ID: <12523.c173620382@nixpkgs.nixlore.dev>
In-Reply-To: <12523@nixpkgs.nixlore.dev>
References: <12523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12523#issuecomment-173620382
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I hope that the current situation is better as of e32172612a83e889045004e7cd9c61394e879acd as it regenerates src list with `subDir` for `libgltf`
