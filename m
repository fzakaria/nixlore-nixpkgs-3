From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: 3.0.7 - security!
Date: Tue, 11 Jun 2019 13:39:57 +0000
Message-ID: <62945.c500845862@nixpkgs.nixlore.dev>
In-Reply-To: <62945@nixpkgs.nixlore.dev>
References: <62945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62945#issuecomment-500845862
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only "high security" fix doesn't help us really; I had to patch faad2 instead: 57aa3ec33 (and we had been missing older patches in there, too).
