From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gtk+: enable xcursor support
Date: Thu, 18 Apr 2013 13:56:29 +0000
Message-ID: <469.c16577715@nixpkgs.nixlore.dev>
In-Reply-To: <469@nixpkgs.nixlore.dev>
References: <469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469#issuecomment-16577715
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat, though the build log does not mention xcursor things, configure script does check Xcursor. 
I have build gtk2 locally and libgtk-x11-2.0.so linked with libXcursor.
