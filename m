From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3 improvements
Date: Fri, 14 Nov 2014 10:16:07 +0000
Message-ID: <247.c63037366@nixpkgs.nixlore.dev>
In-Reply-To: <247@nixpkgs.nixlore.dev>
References: <247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247#issuecomment-63037366
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat gnome versions usually require strict major versions for this reason. Evidently gnome 3.12 stuff is not compatible (styling-wise) with the new gtk. Must be some incompatible change with the css and styling.
I don't think there's a nice solution besides having the older gtk for gnome 3.12.
