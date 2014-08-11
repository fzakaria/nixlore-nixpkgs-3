From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling freetype inside fonts makes everything go into infinite loop somewhere.
Date: Mon, 11 Aug 2014 11:54:36 +0000
Message-ID: <3515.c51770692@nixpkgs.nixlore.dev>
In-Reply-To: <3515@nixpkgs.nixlore.dev>
References: <3515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3515#issuecomment-51770692
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reverted the changes, as they caused many fails, and I don't see how to easily do any checks in the current setup. I'm postponing it to/after fontconfig update, as I had some related restructuring in mind to be done during that.
