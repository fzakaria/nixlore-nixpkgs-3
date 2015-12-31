From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: use libstdc++ from host, not steam runtime
Date: Thu, 31 Dec 2015 12:36:37 +0000
Message-ID: <12029.c168187437@nixpkgs.nixlore.dev>
In-Reply-To: <12029@nixpkgs.nixlore.dev>
References: <12029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12029#issuecomment-168187437
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have pull requests and patches to use native `libstdc++` from time to time -- I wanted to add a `useNativeLibstdc` option but I wanted to have at least one positive report about its usage first ~_^. So far it seems native `libstdc++` doesn't solve these problems.
