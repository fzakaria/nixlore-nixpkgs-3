From: "seqizz" <seqizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Intel i915: *ERROR* failed to enable link training
Date: Sat, 26 Mar 2022 21:51:21 +0000
Message-ID: <36392.c1079781377@nixpkgs.nixlore.dev>
In-Reply-To: <36392@nixpkgs.nixlore.dev>
References: <36392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36392#issuecomment-1079781377
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Guys I was able to overcome this installing the proprietary driver instead of the community one

This issue is about intel graphics which uses i915 module. Afaik Intel doesn't provide any proprietary drivers. Of course if you have another card you can use it to not see this issue.
