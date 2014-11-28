From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/80] GNOME 3.14
Date: Fri, 28 Nov 2014 17:50:23 +0000
Message-ID: <5052.c64917225@nixpkgs.nixlore.dev>
In-Reply-To: <5052@nixpkgs.nixlore.dev>
References: <5052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5052#issuecomment-64917225
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ready! However we cannot merge due to a networkmanager regression in 0.9.10.0. GNOME 3.14 does not work with 0.9.8.10 :(. The regression shows vboxnet interfaces in the NM applet, as stated by @iElectric
