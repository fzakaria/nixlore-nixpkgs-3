From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-*-bin: updates
Date: Thu, 08 Jun 2017 11:30:51 +0000
Message-ID: <26462.c307076771@nixpkgs.nixlore.dev>
In-Reply-To: <26462@nixpkgs.nixlore.dev>
References: <26462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26462#issuecomment-307076771
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the error which was already present before this update, but nevertheless i might ask here how fix it. If you open any ``Browser`` button where file selector shows up, then all channels of firefox-bin crash. I'm probably missing some dependency which is loaded dynamically, but I'm yet to learn how to detect this.

And for those who are looking for Firefox Nightly, look no further then github.commozilla/nixpkgs-mozilla :) and wow does nightly works faster.
