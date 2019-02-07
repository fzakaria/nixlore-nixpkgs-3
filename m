From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: mark compileprocess as timeconsuming
Date: Thu, 07 Feb 2019 10:44:02 +0000
Message-ID: <54548.c461370320@nixpkgs.nixlore.dev>
In-Reply-To: <54548@nixpkgs.nixlore.dev>
References: <54548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54548#issuecomment-461370320
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra, @grahamc: this is a problem for darwin on Hydra.nixos.org.  I believe we want to add "big-parallel" to "supportedFeatures" of "bigmac-guest".  I thought this would be configured in https://github.com/NixOS/nixos-org-configurations but apparently it isn't.
