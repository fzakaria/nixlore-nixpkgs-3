From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightdm appears to have a dependency on accounts service
Date: Wed, 29 Apr 2015 08:20:42 +0000
Message-ID: <7621.c97349938@nixpkgs.nixlore.dev>
In-Reply-To: <7621@nixpkgs.nixlore.dev>
References: <7621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7621#issuecomment-97349938
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wkennington maybe this new version has changed some requirement. On fedora it's clear it depends on accountsservice: http://pkgs.fedoraproject.org/cgit/lightdm.git/tree/lightdm.spec#n57

Also accountsservice is not a gnome thing and makes sense for a modern DM.
