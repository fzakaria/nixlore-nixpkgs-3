From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use RFC 2119 convention to describe package naming convention
Date: Sun, 11 Nov 2018 00:02:58 +0000
Message-ID: <26513.c437631770@nixpkgs.nixlore.dev>
In-Reply-To: <26513@nixpkgs.nixlore.dev>
References: <26513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26513#issuecomment-437631770
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoops, I was basing it on https://nixos.org/nixpkgs/manual/#sec-hierarchy, the text "If it’s used to support software development:" has a raw of
```
     <term>
      If it’s used to support <emphasis>software development</emphasis>:
     </term>
```
Where it should have been as in https://nixos.org/nixos/manual/release-notes.html#sec-release-18.03
```
     <emphasis role="strong"> The OpenSSH service no longer enables support for
     DSA keys by default, which could cause a system lock out. Update your keys
     or, unfavorably, re-enable DSA support manually. </emphasis>
```
