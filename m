From: "PsyanticY" <PsyanticY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] invoice2data: init at 0.2.93
Date: Wed, 23 May 2018 23:02:59 +0000
Message-ID: <40925.c391527527@nixpkgs.nixlore.dev>
In-Reply-To: <40925@nixpkgs.nixlore.dev>
References: <40925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40925#issuecomment-391527527
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli  Rebased the branch. 
The module is using `pdfminer.six` instead of `pdfminer` which is available only for python27. And the package owner is commenting it ( `pdfminer.six`) in the requirements file.
`pdfminer.six`  is not currently available in nixpkgs though.
