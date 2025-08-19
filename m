From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localtimed fails to set time zone
Date: Tue, 19 Aug 2025 08:29:37 +0000
Message-ID: <68489.c3199766470@nixpkgs.nixlore.dev>
In-Reply-To: <68489@nixpkgs.nixlore.dev>
References: <68489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68489#issuecomment-3199766470
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently neither of the daemons that use geoclue to set the timezone work for me. They have issues with polkit or something and don't talk to geoclue
