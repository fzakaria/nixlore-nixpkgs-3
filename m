From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: use skopeo on the right platform
Date: Wed, 31 Jul 2019 18:10:58 +0000
Message-ID: <63865.c516960151@nixpkgs.nixlore.dev>
In-Reply-To: <63865@nixpkgs.nixlore.dev>
References: <63865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63865#issuecomment-516960151
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks correct to me and I don't think there should be a reason to suspect that it should be slower on Hydra than the current release-blocker docker test. Let's keep an eye on it regardless. :)
