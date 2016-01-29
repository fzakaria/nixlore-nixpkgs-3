From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig service: disable when xserver is disabled too
Date: Fri, 29 Jan 2016 16:17:15 +0000
Message-ID: <12672.c176841886@nixpkgs.nixlore.dev>
In-Reply-To: <12672@nixpkgs.nixlore.dev>
References: <12672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12672#issuecomment-176841886
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, I haven't thought about X11 forwarding. `noXlibs` seems a proper solution. Thanks, closing!
