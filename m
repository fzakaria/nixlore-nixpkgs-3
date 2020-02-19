From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mask-rcnn: init at 2.1
Date: Wed, 19 Feb 2020 09:29:07 +0000
Message-ID: <80520.c588121364@nixpkgs.nixlore.dev>
In-Reply-To: <80520@nixpkgs.nixlore.dev>
References: <80520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80520#issuecomment-588121364
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

currently dependency tensor-flow is failing.
`ERROR: /build/output/external/grpc/BUILD:507:1: C++ compilation of rule '@grpc//:gpr_base' failed (Exit 1)
`
seems related to : 
https://github.com/tensorflow/tensorflow/issues/34291
