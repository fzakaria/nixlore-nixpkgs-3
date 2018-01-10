From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fixed output deps
Date: Wed, 10 Jan 2018 02:32:29 +0000
Message-ID: <33681.c356481431@nixpkgs.nixlore.dev>
In-Reply-To: <33681@nixpkgs.nixlore.dev>
References: <33681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33681#issuecomment-356481431
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin stdenv label is a red herring: it's still cached from fixed output. Not sure what the deal is with the 11-100 Linux packages. @grahamc  you know how to get the list?
