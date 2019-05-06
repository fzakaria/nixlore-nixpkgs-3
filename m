From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rngd: harden service config, settings from arch
Date: Mon, 06 May 2019 08:32:11 +0000
Message-ID: <61032.c489546515@nixpkgs.nixlore.dev>
In-Reply-To: <61032@nixpkgs.nixlore.dev>
References: <61032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61032#issuecomment-489546515
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's alright that the NIST beacon doesn't work. The description of this module says: "adds entropy from hardware sources of randomness". I would assume it doesn't include network access. And also the NIST beacon shouldn't be used for real world use.
