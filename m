From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The piwik module has permission errors related to the unix socket it uses.
Date: Sat, 29 Jul 2017 16:40:29 +0000
Message-ID: <27704.c318842684@nixpkgs.nixlore.dev>
In-Reply-To: <27704@nixpkgs.nixlore.dev>
References: <27704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27704#issuecomment-318842684
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sounds like phpfpm had problems starting up.
Does `/run/phpfpm-piwik.sock` exist?

What does `systemctl status phpfpm-piwik.service` say?
What does `systemctl status piwik_setup_update.service` say?
