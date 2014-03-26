From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetype: disable patent-encumbered code by default
Date: Wed, 26 Mar 2014 17:06:33 +0000
Message-ID: <2020.c38710824@nixpkgs.nixlore.dev>
In-Reply-To: <2020@nixpkgs.nixlore.dev>
References: <2020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2020#issuecomment-38710824
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned above, currently the default rendering is as freetype upstream. You need to switch infinality on with env vars. What is better is highly subjective; infinality has the advantage of allowing you to tweak the parameters (or choose from a few defaults, e.g. mimicking Windows, etc.).
