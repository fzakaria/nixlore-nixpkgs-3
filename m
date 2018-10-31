From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: init at 6.3.6_1
Date: Wed, 31 Oct 2018 21:06:41 +0000
Message-ID: <49352.c434847802@nixpkgs.nixlore.dev>
In-Reply-To: <49352@nixpkgs.nixlore.dev>
References: <49352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49352#issuecomment-434847802
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@c0bw3b Thanks for the review! I have addressed all your comments. I also discovered that nxplayer and nxclient have to be wrapped and have access to some additional files; they were working for me only because the path to my development folder was cached in nomachine's settings.
