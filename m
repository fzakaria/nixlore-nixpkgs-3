From: "mkocha2" <mkocha2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shotwell: 0.26.2 -> 0.27.0
Date: Tue, 24 Oct 2017 10:45:29 +0000
Message-ID: <30740.c338950194@nixpkgs.nixlore.dev>
In-Reply-To: <30740@nixpkgs.nixlore.dev>
References: <30740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30740#issuecomment-338950194
X-GitHub-Login: mkocha2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stable versions of Shotwell are a danger to your data too. I am not aware of any photo solution on Linux that doesn't have a history of data loss. I switched to Digikam, but it too has a history of data loss, just slightly less.

Perhaps we should include a warning message in the description that it's pointless to try to create tags in Shotwell manually without some elaborate non-existing backup in place.

I think it's rather anti-social behaviour to "give away" "Free software" that results in material loss of property for most users. NixOS contributes to this by packaging Shotwell. 

https://bugzilla.gnome.org/buglist.cgi?bug_status=__open__&content=shotwell&no_redirect=1&order=Importance&product=shotwell&query_format=specific seems to suggest that Shotwell is not maintained. 

Shotwell suffers from:

- index corruption
- meta-data deletion
-  crashes during mere browsing
- slow imports
- a broken data model

I am in favor of protecting users against themselves and I think it's disappointing that you do not seem to share that approach.
