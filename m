From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Don't run tests when cross-compiling
Date: Sun, 05 Nov 2017 19:32:24 +0000
Message-ID: <30883.c341998551@nixpkgs.nixlore.dev>
In-Reply-To: <30883@nixpkgs.nixlore.dev>
References: <30883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30883#issuecomment-341998551
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor the problem is the default is always off. This would be easy to fix if the default was always on, in which we'd make it always on just for cross.
