From: "PsyanticY" <PsyanticY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] invoice2data: init at 0.2.93
Date: Thu, 24 May 2018 00:58:37 +0000
Message-ID: <40925.c391553576@nixpkgs.nixlore.dev>
In-Reply-To: <40925@nixpkgs.nixlore.dev>
References: <40925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40925#issuecomment-391553576
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the maintainer of the package replyed on  invoice-x/invoice2data#132 : 
> It doesn't work very well and is only optional. So it's not in the requirements.

I think we can either put this PR on hold till  `pdfminer.six`  get  packaged or we can proceed without it as it is optional and it doesn't work well per the owner comment.
cc @flokli
