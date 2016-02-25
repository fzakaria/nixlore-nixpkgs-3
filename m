From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Ruby 2.3.0 package
Date: Thu, 25 Feb 2016 08:36:06 +0000
Message-ID: <12610.c188669429@nixpkgs.nixlore.dev>
In-Reply-To: <12610@nixpkgs.nixlore.dev>
References: <12610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12610#issuecomment-188669429
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat so we'd need to apply https://bugs.ruby-lang.org/issues/11962 ? In the meanwhile qtruby package should use a specific ruby version below 2.3.
