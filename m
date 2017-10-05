From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fix CoreCLR
Date: Thu, 05 Oct 2017 22:02:18 +0000
Message-ID: <25498.c334604664@nixpkgs.nixlore.dev>
In-Reply-To: <25498@nixpkgs.nixlore.dev>
References: <25498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25498#issuecomment-334604664
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@obadz That seem to help. So, it just works. Do you have a chance to try it as well? On [https://github.com/kuznero/nixpkgs/tree/pr/coreclr2](https://github.com/kuznero/nixpkgs/tree/pr/coreclr2) repo: `nix-env -f . -i coreclr`.
