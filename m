From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] NFS improvements
Date: Wed, 01 Feb 2017 11:26:41 +0000
Message-ID: <22303.c276634590@nixpkgs.nixlore.dev>
In-Reply-To: <22303@nixpkgs.nixlore.dev>
References: <22303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22303#issuecomment-276634590
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works fine for NFSv3 and we haven't supported much else so it should be OK. I'll merge in few days unless problems/comments surface.

EDIT: I was misleading -- actually we _do_ support NFSv4, we just didn't support authorized NFSv4.
