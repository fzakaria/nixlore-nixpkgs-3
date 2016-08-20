From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dejadup init:34.2.
Date: Sat, 20 Aug 2016 13:49:33 +0000
Message-ID: <17844.c241201190@nixpkgs.nixlore.dev>
In-Reply-To: <17844@nixpkgs.nixlore.dev>
References: <17844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17844#issuecomment-241201190
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. So it looks like all my concerns & assumptions were outdated or just wrong. There's built-in vala support for gnome-keyring (https://github.com/GNOME/vala/blob/master/vapi/packages/gnome-keyring-1/gnome-keyring-1-custom.vala) and at some point there was libsecret commits which created my confusion. But right now it seems mostly separated so there shouldn't be circular dependencies...
~~I'm still trying to figure it all out, but~~ I already pushed the vala update here https://github.com/NixOS/nixpkgs/pull/17865 without libsecret since that much should be fine.
I'll try doing something about libsecret next.
