From: "outergod" <outergod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: init at 1.14.2
Date: Tue, 20 Dec 2016 10:31:09 +0000
Message-ID: <21150.c268209247@nixpkgs.nixlore.dev>
In-Reply-To: <21150@nixpkgs.nixlore.dev>
References: <21150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21150#issuecomment-268209247
X-GitHub-Login: outergod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure whether waiting for @edolstra is worth it. I have to keep rebasing my changes and fixing conflicts while others and myself are waiting for this feature, so it might be easier to merge the changes and let me file a bug right afterwards that explains how supporting external NSS modules through nscd is a hack and lists things that don't work correctly.
