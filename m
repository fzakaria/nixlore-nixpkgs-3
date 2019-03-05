From: "CrazedProgrammer" <CrazedProgrammer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 19.03 manual does not note changes to kernel configuration
Date: Tue, 05 Mar 2019 14:25:21 +0000
Message-ID: <56827.c469698691@nixpkgs.nixlore.dev>
In-Reply-To: <56827@nixpkgs.nixlore.dev>
References: <56827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56827#issuecomment-469698691
X-GitHub-Login: CrazedProgrammer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand, thanks for the response. Now that I look at it, the previous incompatible changes in 18.09 (extraConfig -> structuredExtraConfig) weren't mentioned in the release notes for 18.09 either.

This is how I got it working again in my config, in case anyone's interested: https://github.com/CrazedProgrammer/nix/commit/2d13a24bdb0ba2cf346d9fb57d435c0492b87cf7.

Should this issue be closed?
