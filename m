From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Fri, 11 Sep 2026 18:35:27 +0000
Message-ID: <553364.c5639038932@nixpkgs.nixlore.dev>
In-Reply-To: <553364@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#issuecomment-5639038932
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260911183527.QY4TdVG95MzKVTmpDNjEC90B23CiqzEMwVDtn5oS-Ws@z>

Perhaps you could show how a freeformType and one recursive type would work in your scheme? 
Also one option named 'example' or 'type'
how do you know you have reached a leaf in your scheme?

Edit: yes I have thought about using something like openapi that is able to express the typual shape of what the a configuration tolerates as input values.

I've built that openapi thing together with @hgl for the clan project. For nixos a simpler version of that would be sufficient. But not sure if it's worth the complexity, or if we can have something more simple.
