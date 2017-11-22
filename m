From: "sylvestre" <sylvestre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to enable enableOfficialBranding on Firefox?
Date: Wed, 22 Nov 2017 14:53:13 +0000
Message-ID: <31843.c346372756@nixpkgs.nixlore.dev>
In-Reply-To: <31843@nixpkgs.nixlore.dev>
References: <31843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31843#issuecomment-346372756
X-GitHub-Login: sylvestre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the person who did part of the work described in the LWN article and release manager working for Mozilla, I can confirm the statement that I made in https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=815006
@garbas shared with me the list of patches applied for the Nix package. As they are just for portability and tiny modifications, they don't alter the experience of the product. In parallel, Rok also shared the build options. They seem good (even if I cannot judge the quality of the packaging of the underlying dependencies like sqlite, png, etc). 
Therefor, as long as you keep the patch queue sane and you don't alter the experience of Firefox users, you won't have any issues using the official branding.
