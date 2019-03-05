From: "lejonet" <lejonet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ceph: 12.2.7->13.2.4
Date: Tue, 05 Mar 2019 18:06:07 +0000
Message-ID: <49866.c469788470@nixpkgs.nixlore.dev>
In-Reply-To: <49866@nixpkgs.nixlore.dev>
References: <49866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49866#issuecomment-469788470
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This (sledgehammer) appears to work, but I'd really prefer to figure out why cherrypy reports a wrong version, but only in the (weird?) ceph env.
> 
> [srhb@ef3a380](https://github.com/srhb/nixpkgs/commit/ef3a3807f75719f26563128e0bce5dc1b0afe64f)

I will see if I can get some digging done on it tonight, I agree with you that even if that sledgehammer works, it feels appropriate to find the root cause of it. So that we can fix the actual problem instead of hiding the symptoms.
