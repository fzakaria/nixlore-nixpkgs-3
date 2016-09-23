From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hardeningEnable and hardeningDisable not documented
Date: Fri, 23 Sep 2016 19:10:15 +0000
Message-ID: <18887.c249277939@nixpkgs.nixlore.dev>
In-Reply-To: <18887@nixpkgs.nixlore.dev>
References: <18887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18887#issuecomment-249277939
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. And what they do exactly (why there’s two). It seemed to me like `hardeningEnable = []` doesn’t actually disable all flags (what I expected).
