From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: add version with no private key access rights check
Date: Mon, 17 Nov 2014 17:01:22 +0000
Message-ID: <5015.c63336968@nixpkgs.nixlore.dev>
In-Reply-To: <5015@nixpkgs.nixlore.dev>
References: <5015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5015#issuecomment-63336968
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very strange. I've got that big scary looking warning about unprotected key file before, but now that I look at the code it shouldn't have been unless nixbld was the owner of the file (maybe I've set it this way before?), and it indeed works. Silly me, forget this patch then.
