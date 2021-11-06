From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No archive context menu after installing thunar-archive-plugin
Date: Sat, 06 Nov 2021 20:17:20 +0000
Message-ID: <66735.c962504631@nixpkgs.nixlore.dev>
In-Reply-To: <66735@nixpkgs.nixlore.dev>
References: <66735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66735#issuecomment-962504631
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting the same behavior in 21.05, presumably this just never really got touched. In my "advanced" preferences menu, when volman is added to the `thunarPlugins` array, enabling/disabling volume management is an option, but not archive manager. Presumably the archive manager plugin isn't actually installing...? I lack the experience in digging into the technical side of this to answer that more fully.
