From: "blueyed" <blueyed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: Gtk-WARNING **: Unable to locate theme engine in module_path: "murrine",
Date: Sat, 07 Mar 2015 23:46:33 +0000
Message-ID: <6698.c77719325@nixpkgs.nixlore.dev>
In-Reply-To: <6698@nixpkgs.nixlore.dev>
References: <6698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6698#issuecomment-77719325
X-GitHub-Login: blueyed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat 
IIRC the path in `passthru` is not absolute, but relative to the derivation.
(regarding my patch above)
