From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 20.03
Date: Tue, 25 Feb 2020 11:16:06 +0000
Message-ID: <80379.c590816527@nixpkgs.nixlore.dev>
In-Reply-To: <80379@nixpkgs.nixlore.dev>
References: <80379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80379#issuecomment-590816527
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IIRC our Firefox is doomed for the regular i686 build, as some build steps will probably never fit into 4G address space anymore. I don't expect there will be enough motivation to somehow solve this in nixpkgs; perhaps we should just mark that variant as broken.

Can't it be cross-compiled? Or am I misunderstanding the issue?
