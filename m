From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] ed: fix cross build
Date: Sat, 09 Dec 2017 07:16:06 +0000
Message-ID: <32489.c350429582@nixpkgs.nixlore.dev>
In-Reply-To: <32489@nixpkgs.nixlore.dev>
References: <32489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32489#issuecomment-350429582
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be CC. I'm going to chalk this up as things been broken until https://github.com/NixOS/nixpkgs/pull/26805 lands. The existing `crossConfig` logic I put in the setup hook is not correct.
