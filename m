From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacefm: sudo and gksu fixes #15758 and license update
Date: Sat, 02 Jul 2016 15:16:00 +0000
Message-ID: <16650.c230106626@nixpkgs.nixlore.dev>
In-Reply-To: <16650@nixpkgs.nixlore.dev>
References: <16650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16650#issuecomment-230106626
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm @jagajaga k I've added the defaults as you suggested and used an enable bool to make sure the default dependencies aren't installed system-wide.
