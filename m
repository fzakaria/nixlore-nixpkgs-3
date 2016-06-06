From: "martijnvermaat" <martijnvermaat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-utils: fix dependency on gnused in $PATH
Date: Mon, 06 Jun 2016 10:16:07 +0000
Message-ID: <15737.c223920095@nixpkgs.nixlore.dev>
In-Reply-To: <15737@nixpkgs.nixlore.dev>
References: <15737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15737#issuecomment-223920095
X-GitHub-Login: martijnvermaat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar yes, but `amazon-grow-partition` is not deployed from `nixpkgs`, it is in the AMI initrd, which has already booted at that point, right?
