From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux config: SND_HDA_CODEC_CA0132_DSP for <5.7
Date: Fri, 17 Apr 2020 18:11:02 +0000
Message-ID: <85426.c615389906@nixpkgs.nixlore.dev>
In-Reply-To: <85426@nixpkgs.nixlore.dev>
References: <85426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85426#issuecomment-615389906
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I am neither removing nor adding a new configuration option, IMO it wouldn't make much sense to link the individual distribution kernel configurations here. This adjusts only the `whenOlder` condition to be inline with the default being enabled upstream.
