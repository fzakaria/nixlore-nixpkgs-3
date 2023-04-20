From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mount option x-systemd.makefs fails due to hardcoded path
Date: Thu, 20 Apr 2023 22:38:13 +0000
Message-ID: <41180.c1517026120@nixpkgs.nixlore.dev>
In-Reply-To: <41180@nixpkgs.nixlore.dev>
References: <41180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41180#issuecomment-1517026120
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I was the one sending that patch upstream/ opening the PR ;-)

We try to actively remove the number of patches we ship downstream in systemd (https://github.com/NixOS/nixpkgs/issues/80038). Which means, making this a proper patch, patching things the way upstream likes it will reduce the effort to just send it upstream afterwards.
