From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: respect cross compilation
Date: Sun, 16 Sep 2018 18:08:04 +0000
Message-ID: <43833.c421806031@nixpkgs.nixlore.dev>
In-Reply-To: <43833@nixpkgs.nixlore.dev>
References: <43833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43833#issuecomment-421806031
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

N.B. the 18.09 version of this is laxer and happily mixes up build time and run time deps so the normal stdenv.shell suffices.
