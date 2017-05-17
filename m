From: "aptlin" <aptlin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gensim: added Gensim 2.1.0 and related tools
Date: Wed, 17 May 2017 11:53:50 +0000
Message-ID: <25804.c302067314@nixpkgs.nixlore.dev>
In-Reply-To: <25804@nixpkgs.nixlore.dev>
References: <25804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25804#issuecomment-302067314
X-GitHub-Login: aptlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh, so we need to use **boto** then, not **boto3**, sorry for the confusion -- I checked only if **smart_open** builds fine. I have reverted to **boto**. Could you please try again?
