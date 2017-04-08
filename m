From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdgpu-pro: 16.60 -> 17.10
Date: Sat, 08 Apr 2017 18:50:31 +0000
Message-ID: <24749.c292737932@nixpkgs.nixlore.dev>
In-Reply-To: <24749@nixpkgs.nixlore.dev>
References: <24749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24749#issuecomment-292737932
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty straightforward update.  I rebased all the patches, and some of the linux-4.9 changes had been done upstream.  I had to add an empty amdkcl_io_init() to fix a missing symbol on 4.9 (https://github.com/NixOS/nixpkgs/pull/24749/files#diff-8d4e1533a818ba8e21cc062ff8de7e4fR20).
