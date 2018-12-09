From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: borgbackup.jobs.* does not serialize access to the same repo
Date: Sun, 09 Dec 2018 21:51:36 +0000
Message-ID: <51778.c445575194@nixpkgs.nixlore.dev>
In-Reply-To: <51778@nixpkgs.nixlore.dev>
References: <51778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51778#issuecomment-445575194
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can always set `startAt = [ ]` and have some other program start the backup jobs. This is definitely out of scope for the NixOS module.
