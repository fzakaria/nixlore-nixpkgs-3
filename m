From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sonic-pi crashes at startup
Date: Sun, 16 Feb 2020 15:26:42 +0000
Message-ID: <41622.c586719247@nixpkgs.nixlore.dev>
In-Reply-To: <41622@nixpkgs.nixlore.dev>
References: <41622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41622#issuecomment-586719247
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Phlogistique @kamilchm sonic-py is broken now because we don't have ruby 2.4 anymore but sonic-py doesn't support 2.7 yet: https://github.com/samaaron/sonic-pi/issues/2179

Should we keep it and can we fix it or should we remove it?
