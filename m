From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make NixOS more SSD-friendly
Date: Thu, 06 Sep 2018 07:13:09 +0000
Message-ID: <46109.c418989676@nixpkgs.nixlore.dev>
In-Reply-To: <46109@nixpkgs.nixlore.dev>
References: <46109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46109#issuecomment-418989676
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but for SSDs it seems best to use `nix.autoOptimiseStore = true;`  &ndash; that can be expensive on rotating HDDs, which is possibly why it isn't the default.
