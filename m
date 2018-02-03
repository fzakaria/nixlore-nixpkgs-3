From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra build failure is not reproducible with sandbox (missing latex package)
Date: Sat, 03 Feb 2018 22:12:21 +0000
Message-ID: <34387.c362858715@nixpkgs.nixlore.dev>
In-Reply-To: <34387@nixpkgs.nixlore.dev>
References: <34387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34387#issuecomment-362858715
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will give it a try, thank you. So far the most common failure for me is building the `singular` package, although it seems to fail at different points. Second most common is `giac` failing to find `flex` (I assume it's trying to regenerate some sort of a lexer).
Let me try with your branch as is and if needed we can perhaps add more tracing.
