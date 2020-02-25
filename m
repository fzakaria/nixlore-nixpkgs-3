From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 20.03
Date: Tue, 25 Feb 2020 10:54:06 +0000
Message-ID: <80379.c590807744@nixpkgs.nixlore.dev>
In-Reply-To: <80379@nixpkgs.nixlore.dev>
References: <80379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80379#issuecomment-590807744
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why the abortions; I restarted them.

IIRC our Firefox is doomed for the regular i686 build, as some build steps will probably never fit into 4G address space anymore.  I don't expect there will be enough motivation to somehow solve this in nixpkgs; perhaps we should just mark that variant as broken.
