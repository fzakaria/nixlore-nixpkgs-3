From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installer: add graphical GNOME iso
Date: Thu, 08 Oct 2015 13:10:39 +0000
Message-ID: <10288.c146539163@nixpkgs.nixlore.dev>
In-Reply-To: <10288@nixpkgs.nixlore.dev>
References: <10288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10288#issuecomment-146539163
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should do this. Building more ISOs puts quite a load on Hydra (especially the graphical ISOs, which are very large) and on the channel update script (since it needs to upload the ISOs to EC2). One graphical ISO is enough IMHO.
