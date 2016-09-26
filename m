From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rethink httpd subservices
Date: Mon, 26 Sep 2016 14:22:33 +0000
Message-ID: <18977.c249584005@nixpkgs.nixlore.dev>
In-Reply-To: <18977@nixpkgs.nixlore.dev>
References: <18977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18977#issuecomment-249584005
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it maybe make sense for the PHP applications to use php-fpm to decouple them from a specific HTTP server? Then an only a FCGI abstraction for every HTTP server would be needed.
