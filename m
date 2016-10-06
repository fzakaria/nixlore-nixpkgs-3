From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] gnome3_22: call for testing
Date: Thu, 06 Oct 2016 15:35:56 +0000
Message-ID: <19081.c252000376@nixpkgs.nixlore.dev>
In-Reply-To: <19081@nixpkgs.nixlore.dev>
References: <19081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19081#issuecomment-252000376
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry to be so late. I read [fontconfig changelog](https://cgit.freedesktop.org/fontconfig/tree/README?id=2.12.1) and see no indication to need to bump `configVersion`. We only had the problem once, over the last few years I follow. Best leave it as it was, at least until someone finds (a serious) config incompatibility.
