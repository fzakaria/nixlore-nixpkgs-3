From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update from 16.03 to 16.09, problems with /var/setuid-wrappers
Date: Wed, 01 Mar 2017 19:51:09 +0000
Message-ID: <19862.c283449871@nixpkgs.nixlore.dev>
In-Reply-To: <19862@nixpkgs.nixlore.dev>
References: <19862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19862#issuecomment-283449871
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's just in the standard output. My hypothesis is, since you use sudo it's not able to run the migration for the wrappers.
