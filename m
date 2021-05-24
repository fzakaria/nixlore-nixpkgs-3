From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using clang is impure
Date: Mon, 24 May 2021 15:04:18 +0000
Message-ID: <24697.c847103337@nixpkgs.nixlore.dev>
In-Reply-To: <24697@nixpkgs.nixlore.dev>
References: <24697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24697#issuecomment-847103337
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer We just hit this yet again at my company, and I still don't have a good solution to offer.  Is there any clarification as to whether we want to continue eliminating references to global paths from packages, or whether we're okay with relying on sandboxing for isolation?
