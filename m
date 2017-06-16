From: "ciil" <ciil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltris: init at 1.0.19
Date: Fri, 16 Jun 2017 19:44:00 +0000
Message-ID: <26652.c309117576@nixpkgs.nixlore.dev>
In-Reply-To: <26652@nixpkgs.nixlore.dev>
References: <26652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26652#issuecomment-309117576
X-GitHub-Login: ciil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the link. I didn't even think to check the actual source for some unreleased code addressing the problem. Luckily, there's a subversion repository, so patch extraction was easy and with the patch applied it now builds locally with current gcc well enough.

I think the patch name and content (including the simple ChangeLog at the beginning) should suffice as a comment for why it's there?
