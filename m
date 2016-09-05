From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Owncloud webdav issue
Date: Mon, 05 Sep 2016 06:23:33 +0000
Message-ID: <12087.c244667004@nixpkgs.nixlore.dev>
In-Reply-To: <12087@nixpkgs.nixlore.dev>
References: <12087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12087#issuecomment-244667004
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those not tied to Owncloud+Nginx, you can try this Nextcloud+Lighttpd NixOS module: https://github.com/bjornfor/nixos-config/blob/master/options/nextcloud.nix. (WebDAV works.)
