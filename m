From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postgresql shouldn't remove static libraries
Date: Tue, 08 Jan 2019 00:15:45 +0000
Message-ID: <24494.c452129036@nixpkgs.nixlore.dev>
In-Reply-To: <24494@nixpkgs.nixlore.dev>
References: <24494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24494#issuecomment-452129036
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#51155 changed the code @josephjohncox is talking about to remove .a files on Darwin also.

This comment might explain why it's there in the first place: https://github.com/NixOS/nixpkgs/issues/50902#issuecomment-442276324
