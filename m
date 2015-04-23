From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Wine: add several dependencies
Date: Thu, 23 Apr 2015 18:56:58 +0000
Message-ID: <7234.c95685574@nixpkgs.nixlore.dev>
In-Reply-To: <7234@nixpkgs.nixlore.dev>
References: <7234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7234#issuecomment-95685574
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not so "pre-release" as it's "a bundle of patches which may (or may not) be pulled in master". For example, core Wine developers are opposed to pulling Pulseaudio patches at all. Another very important feature of this patchset is CSMT which brings considerable performance wins to Direct3D applications -- and is not going to land anytime soon, too. This patchset is also partially included in Fedora because of these reasons.
