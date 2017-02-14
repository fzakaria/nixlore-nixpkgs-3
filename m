From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix byobu, closes #14443
Date: Tue, 14 Feb 2017 15:12:30 +0000
Message-ID: <22774.c279734091@nixpkgs.nixlore.dev>
In-Reply-To: <22774@nixpkgs.nixlore.dev>
References: <22774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22774#issuecomment-279734091
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pointing out the other copy of newt. I'll fix that and try to fix the python wrapping part.

@FRidh 

> Why do you prefix PYTHONPATH? What is needed for?

libnewt provides a python module called "snack". byobu-config depends on that.
