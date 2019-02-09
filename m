From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding KDE's KTouch typing tutor
Date: Sat, 09 Feb 2019 18:22:48 +0000
Message-ID: <36984.c462067249@nixpkgs.nixlore.dev>
In-Reply-To: <36984@nixpkgs.nixlore.dev>
References: <36984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36984#issuecomment-462067249
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently (@samueldr found this), ktouch was added in #53859 and backported to 18.09 #53887. So now ktouch is in staging and release-18.09, but not yet master and thus not unstable either. Weird situation. You can wait until staging reaches unstable, or pick that package from 18.09 for now.
