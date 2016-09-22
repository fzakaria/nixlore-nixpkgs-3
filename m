From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install doesn't ask for root password anymore
Date: Thu, 22 Sep 2016 20:33:34 +0000
Message-ID: <18808.c249019809@nixpkgs.nixlore.dev>
In-Reply-To: <18808@nixpkgs.nixlore.dev>
References: <18808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18808#issuecomment-249019809
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That solution feels kind of brittle, since if anybody changes the absolute symlink to relative, it will break again.
