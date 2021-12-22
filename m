From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwrapped GCC is propagated to user environments
Date: Wed, 22 Dec 2021 18:26:45 +0000
Message-ID: <21751.c999779829@nixpkgs.nixlore.dev>
In-Reply-To: <21751@nixpkgs.nixlore.dev>
References: <21751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21751#issuecomment-999779829
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann I am not sure CC_FOR_BUILD is set at all in this case, I think autoconf is just guessing names, tries with the prefix first, and then slips passed the wrapped one to find the unwrapped one. But I am not sure.
