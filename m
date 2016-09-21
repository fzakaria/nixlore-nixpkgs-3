From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Miscellaneous: Don't use mkEnableOption
Date: Wed, 21 Sep 2016 05:15:40 +0000
Message-ID: <18803.c248513773@nixpkgs.nixlore.dev>
In-Reply-To: <18803@nixpkgs.nixlore.dev>
References: <18803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18803#issuecomment-248513773
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chris-martin well, I'm not an absolutist, if it makes sense to "downgrade" expressions individually then separate commits are IMHO always in order. In this case however I don't think there is any reason for that, either we use mkEnableOption or not. Also for this PR to be complete you should  take a pass over the documentation and make appropriate changes.
