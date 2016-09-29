From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] amazon ec2 and ami fixes
Date: Thu, 29 Sep 2016 05:38:32 +0000
Message-ID: <19031.c250374821@nixpkgs.nixlore.dev>
In-Reply-To: <19031@nixpkgs.nixlore.dev>
References: <19031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19031#issuecomment-250374821
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could have sworn there was some rationale for _only_ fetching the metadata the first time around, but I can't remember what that might be (if anything). If there is such a rationale, we _really_ ought to document the reason in that script :pray: 

Otherwise, this looks great to me.
