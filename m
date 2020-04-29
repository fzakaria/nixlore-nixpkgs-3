From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salt: 2019.2.0 -> 3000.2
Date: Wed, 29 Apr 2020 21:57:58 +0000
Message-ID: <85561.c621487154@nixpkgs.nixlore.dev>
In-Reply-To: <85561@nixpkgs.nixlore.dev>
References: <85561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85561#issuecomment-621487154
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In that case, I suggest:
* [ ] this PR should be renamed 2019.2.0 -> 3000.2
* [ ] After this is merged, create **2x new PR** with backports to [19.09] and [20.03] (see CONTIBUTING.md)

I'm not sure if the backports should be of 2019.2.4 or 3000.2. I don't know enough about this package to know how much breaking changes there are b/w 2019 & 3000. @Mic92, thoughts?
