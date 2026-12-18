From: "odygrd" <odygrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quill-log: init at 10.1.0
Date: Fri, 18 Dec 2026 11:51:04 +0000
Message-ID: <602827.c7839527810@nixpkgs.nixlore.dev>
In-Reply-To: <602827@nixpkgs.nixlore.dev>
References: <602827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602827#issuecomment-7839527810
X-GitHub-Login: odygrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, Quill maintainer here. I opened https://github.com/iw4x/launcher/pull/84 to update the launcher to Quill 14.1.0, the latest release.

Nixpkgs currently has 14.0.0. I checked that the updated logging code compiles against that version too, though the launcher manifest pins 14.1.0. I'm not sure what else is needed on the build2 packaging side, but hopefully this helps avoid maintaining a separate Quill 10 package once the update lands.
