From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor NVidia drivers
Date: Sat, 11 Feb 2017 10:38:12 +0000
Message-ID: <22304.c279135746@nixpkgs.nixlore.dev>
In-Reply-To: <22304@nixpkgs.nixlore.dev>
References: <22304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22304#issuecomment-279135746
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Those look interesting:

1) I'm confused at what tries to run `nvidia-persistenced`. I have packaged it but without a NixOS module and such -- it is supposed to be a daemon which keeps CUDA state in memory or something like that;
2) Paths for application profiles need to be fixed, I'll look into that.
