From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] gnome3_22: call for testing
Date: Fri, 14 Oct 2016 15:22:40 +0000
Message-ID: <19081.c253832915@nixpkgs.nixlore.dev>
In-Reply-To: <19081@nixpkgs.nixlore.dev>
References: <19081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19081#issuecomment-253832915
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- gstreamer: so gnome 3.22 won't work with 1.8.x? Release might happen soon, as they're RC1 for two weeks already, but there might (theoretically) be lots of work on other packages to use the newer version.
- vte-select-text: it seemed pointless to me to create a separate expression when almost all would be the same. 45bf78373e
