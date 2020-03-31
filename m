From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation.nixos.enable: Default to false
Date: Tue, 31 Mar 2020 12:35:30 +0000
Message-ID: <83871.c606599248@nixpkgs.nixlore.dev>
In-Reply-To: <83871@nixpkgs.nixlore.dev>
References: <83871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83871#issuecomment-606599248
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know... for interactively used systems, one or two seconds of evaluation sounds quite cheap to me.  For other systems it sounds better disabled by default.  I'm not sure how to well differentiate among these, but if you agreed, we could at least approximate (say, those with graphical display managers).
