From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: journal flooded with messages after every channel update
Date: Sat, 25 Aug 2018 15:02:51 +0000
Message-ID: <26093.c415975271@nixpkgs.nixlore.dev>
In-Reply-To: <26093@nixpkgs.nixlore.dev>
References: <26093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26093#issuecomment-415975271
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This](https://github.com/awestendorf/xf86-input-synaptics/blob/86460318ba5606ef41712b52e50bf7b2ba083226/src/eventcomm.c#L51) seems to be the source of the error.
