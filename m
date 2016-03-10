From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use HTTPS for all URLs
Date: Thu, 10 Mar 2016 13:29:34 +0000
Message-ID: <13809.c194838945@nixpkgs.nixlore.dev>
In-Reply-To: <13809@nixpkgs.nixlore.dev>
References: <13809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13809#issuecomment-194838945
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see a major reason to require https. Sure, if upstream provides both http and https, then we should prefer https, but I don't think we need to require it.
