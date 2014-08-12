From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling freetype inside fonts makes everything go into infinite loop somewhere.
Date: Tue, 12 Aug 2014 12:52:49 +0000
Message-ID: <3515.c51909359@nixpkgs.nixlore.dev>
In-Reply-To: <3515@nixpkgs.nixlore.dev>
References: <3515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3515#issuecomment-51909359
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it's fontconfig-related, you might be able to get more information by setting `FC_DEBUG=4095` or similar. http://www.freedesktop.org/software/fontconfig/fontconfig-user.html#DEBUG
