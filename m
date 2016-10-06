From: "kvz" <kvz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smokeping: init at 2.6.11
Date: Thu, 06 Oct 2016 10:55:25 +0000
Message-ID: <17090.c251930063@nixpkgs.nixlore.dev>
In-Reply-To: <17090@nixpkgs.nixlore.dev>
References: <17090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17090#issuecomment-251930063
X-GitHub-Login: kvz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah great thanks for pointing me to that fping fix! The cropper fix is very usefull too. 

From what I can tell, if you already run a webserver and just want to serve static content, you do need the e.g. `-static=/var/www/smokeping` arg to generate the html indices (http://oss.oetiker.ch/smokeping/doc/smokeping.en.html). Before that, I did see images in the cache but no htmls.
