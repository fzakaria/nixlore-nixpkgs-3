From: "winpat" <winpat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termshark: init at 1.0.0
Date: Tue, 30 Apr 2019 13:11:06 +0000
Message-ID: <60417.c487946033@nixpkgs.nixlore.dev>
In-Reply-To: <60417@nixpkgs.nixlore.dev>
References: <60417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60417#issuecomment-487946033
X-GitHub-Login: winpat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ...
> I found removing the line `subPackages = [ "." ];` fixed things, and otherwise no binary was installed. Hope this helps.

This helped indeed. Thank you very much! 

The package works now as expected.
