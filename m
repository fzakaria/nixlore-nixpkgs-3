From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] nvidia-firmware: init at 325.15 - calling all nvidia users
Date: Fri, 21 Apr 2017 11:01:27 +0000
Message-ID: <25075.c296162092@nixpkgs.nixlore.dev>
In-Reply-To: <25075@nixpkgs.nixlore.dev>
References: <25075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25075#issuecomment-296162092
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding inclusion in `enableAllFirmware`, could this package conflict with the full nvidia package? (E.g. cause `nvidia.ko` to use firmware from this package, which might be a different version of the upstream package.)
