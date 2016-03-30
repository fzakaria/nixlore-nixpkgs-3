From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkins: copy .war to $out, fixes #14137
Date: Wed, 30 Mar 2016 20:19:35 +0000
Message-ID: <14319.c203614905@nixpkgs.nixlore.dev>
In-Reply-To: <14319@nixpkgs.nixlore.dev>
References: <14319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14319#issuecomment-203614905
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @grahamc!

Would `mv` instead of `cp` accomplish the same thing slightly faster?
