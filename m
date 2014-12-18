From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: make curl wrappers optional
Date: Thu, 18 Dec 2014 09:40:18 +0000
Message-ID: <5383.c67462376@nixpkgs.nixlore.dev>
In-Reply-To: <5383@nixpkgs.nixlore.dev>
References: <5383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5383#issuecomment-67462376
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens I think this should be applied for 14.12 too. I spent hours to figure out why PHP did such nasty things with fopen(url) on NixOS.
