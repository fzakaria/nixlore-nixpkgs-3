From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to override the default compiler
Date: Wed, 31 Oct 2018 14:27:55 +0000
Message-ID: <38552.c434707937@nixpkgs.nixlore.dev>
In-Reply-To: <38552@nixpkgs.nixlore.dev>
References: <38552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38552#issuecomment-434707937
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I'd think the CC_FOR_BUILD and CC environment variables would be defined correctly on the native case, if only we could use full paths for them to not get screwed by PATH.
