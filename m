From: "ashgillman" <ashgillman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-url: URLs containing special characters are not supported
Date: Tue, 28 Feb 2017 21:50:12 +0000
Message-ID: <6165.c283171351@nixpkgs.nixlore.dev>
In-Reply-To: <6165@nixpkgs.nixlore.dev>
References: <6165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6165#issuecomment-283171351
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to confirm I understand, every time you wish to include such a url, you must prefetch it first using --name. You can't change the name within fetchurl?
