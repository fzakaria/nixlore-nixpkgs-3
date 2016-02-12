From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdnsd service: init
Date: Fri, 12 Feb 2016 12:55:21 +0000
Message-ID: <12932.c183314221@nixpkgs.nixlore.dev>
In-Reply-To: <12932@nixpkgs.nixlore.dev>
References: <12932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12932#issuecomment-183314221
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand correctly, `networking.nameservers = [ "::1" ]` would be desired in all cases (to actually use pdnsd). Let's leave the other option out for now, while #12550 is discussed.
