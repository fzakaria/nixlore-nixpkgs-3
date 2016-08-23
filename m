From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 16.03 dropbear initrd not seeing keys
Date: Tue, 23 Aug 2016 13:21:36 +0000
Message-ID: <17927.c241727874@nixpkgs.nixlore.dev>
In-Reply-To: <17927@nixpkgs.nixlore.dev>
References: <17927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17927#issuecomment-241727874
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are welcome! I've pushed a fix -- we now verify that keys have really got into initrd or fail during build.
