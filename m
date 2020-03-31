From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iso-image: normalize volumeID
Date: Tue, 31 Mar 2020 00:16:49 +0000
Message-ID: <83551.c606320325@nixpkgs.nixlore.dev>
In-Reply-To: <83551@nixpkgs.nixlore.dev>
References: <83551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83551#issuecomment-606320325
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps https://wiki.osdev.org/ISO_9660#Rock_Ridge_and_Joliet has something to do with it. I see there's various improvements and extensions. For that matter, I see fedora has volume id's with dashes https://gitlab.com/libosinfo/osinfo-db/-/blob/master/data/os/fedoraproject.org/fedora-31.xml.in#L36. So perhaps there's something we're missing here.
