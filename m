From: "aborsu" <aborsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Owncloud latest
Date: Thu, 05 Nov 2015 07:26:24 +0000
Message-ID: <10514.c153976757@nixpkgs.nixlore.dev>
In-Reply-To: <10514@nixpkgs.nixlore.dev>
References: <10514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10514#issuecomment-153976757
X-GitHub-Login: aborsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matejc 
I've successfully updated a test owncloud from 7.0.5 to 7.0.10 many times. I only have one issue left, that the version number in the admin interface doesn't update, but the version number in the php config is correct and if I rerun the update script it confirms the database is up to date.
As you said, webdav doesn't seem to work in owncloud 8+ so I propose that we update to version 7.0.10 while that gets sorted.
