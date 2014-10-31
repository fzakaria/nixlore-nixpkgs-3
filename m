From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost156: remove separate lib directory
Date: Fri, 31 Oct 2014 05:39:01 +0000
Message-ID: <4739.c61221072@nixpkgs.nixlore.dev>
In-Reply-To: <4739@nixpkgs.nixlore.dev>
References: <4739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4739#issuecomment-61221072
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have a separate /lib to reduce the size of downloads since /include is gigantic. I made -lib and -dev propagate through the boost package, boost should work in almost any reasonable autoconfigured package. This is still contained only in pr #4085.
